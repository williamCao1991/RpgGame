var _edata = obj_combat_enemy.data;
var _enemy_damage = 0;
var _attack_name = "";

// =========================
// BOSS LOGIC
// =========================
if (_edata.is_boss)
{
    // === PHASE 2 NUKE RESOLVE ===
    if (_edata.phase == 2 && _edata.state == "charging")
    {
        _edata.state = "nuke";
        obj_combat_enemy.sprite_index = spr_boss_power;

        _enemy_damage = _edata.enemy_atk * random_range(1.6, 2.0);
        _attack_name = "Cataclysm";

        // Class modifiers
        switch (global.player_class)
        {
            case "knight":
                _enemy_damage *= 0.6;
                break;

            case "rogue":
                if (random(1) < 0.5)
                    _enemy_damage = 0;
                break;

            case "wizard":
                break;
        }

        // Return to correct idle
        _edata.state = "idle";
        if (_edata.phase == 1)
            obj_combat_enemy.sprite_index = spr_boss_idle;
        else
            obj_combat_enemy.sprite_index = spr_phase2_idle;
    }
    else
    {
        var choice = irandom(2);

        // === PHASE 1 ===
        if (_edata.phase == 1)
        {
            switch (choice)
            {
                case 0:
                    _enemy_damage = _edata.enemy_atk * random_range(0.9, 1.2);
                    _attack_name = "Claw Swipe";
                    break;

                case 1:
                    _enemy_damage = _edata.enemy_atk * random_range(1.2, 1.5);
                    _attack_name = "Heavy Slam";
                    break;

                case 2:
                    _enemy_damage = _edata.enemy_atk * random_range(0.8, 1.0);
                    obj_combat_player.data.eng = max(0, obj_combat_player.data.eng - 2);
                    _attack_name = "Energy Drain";
                    break;
            }

            obj_combat_enemy.sprite_index = spr_boss_atk;
        }
        else
        {
            // === PHASE 2 ===
            switch (choice)
            {
                case 0:
                    _enemy_damage = _edata.enemy_atk * random_range(1.1, 1.4);
                    _attack_name = "Inferno Slash";
                    obj_combat_enemy.sprite_index = spr_boss_atk;
                    break;

                case 1:
                    _enemy_damage = 0;
                    _attack_name = "The Infernal Core gathers power...";
                    _edata.state = "charging";
                    obj_combat_enemy.sprite_index = spr_boss_charge;
                    break;

                case 2:
                    _enemy_damage = _edata.enemy_atk * random_range(1.0, 1.2);
                    obj_combat_player.data.eng = max(0, obj_combat_player.data.eng - 3);
                    _attack_name = "Soul Burn";
                    obj_combat_enemy.sprite_index = spr_boss_atk;
                    break;
            }
        }
    }
}
else
{
    // === NORMAL ENEMY ===
    _enemy_damage = _edata.enemy_atk * random_range(0.7, 1.2);
    _attack_name = "Attack";
}

// =========================
// APPLY DAMAGE
// =========================
obj_combat_player.data.hp -= _enemy_damage;

// =========================
// VISUALS
// =========================
var px = obj_combat_player.x;
var py = obj_combat_player.y;

instance_create_layer(px + 30, py + 30, "Instances", obj_attack_vfx);

var dmg_popup = instance_create_layer(px + 30, py + 10, "Instances", obj_damage_popup);
dmg_popup.text = _attack_name + ": " + string(floor(_enemy_damage));
dmg_popup.text_color = c_red;

// =========================
// RESET TURN
// =========================
enemy_turn = 0;

// Return to idle AFTER attack animation
if (_edata.is_boss && _edata.state != "charging")
{
    if (_edata.phase == 1)
        obj_combat_enemy.sprite_index = spr_boss_idle;
    else
        obj_combat_enemy.sprite_index = spr_phase2_idle;
}

// =========================
// END CHECK
// =========================
if (check_for_end())
{
    alarm[2] = 60;
}