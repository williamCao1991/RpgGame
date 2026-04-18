function scr_enemy_pools(_room) {
    var _stage_1_pool = [
        { name: "Coyote", atk: 3, def: 3, agi: 1, mag: 1, sprite: spr_enemy_coyote  },
        { name: "Snake",  atk: 3, def: 1, agi: 1, mag: 3, sprite: spr_enemy_snake   },
        { name: "Bandit", atk: 2, def: 2, agi: 3, mag: 1, sprite: spr_enemy_bandit  },
    ];
    var _stage_2_pool = [
        { name: "Crystal Golem", atk: 3, def: 4, agi: 2, mag: 1, sprite: spr_enemy_crystalgolem },
        { name: "Undead",        atk: 4, def: 2, agi: 2, mag: 2, sprite: spr_enemy_undead       },
        { name: "Sporling",      atk: 3, def: 3, agi: 3, mag: 1, sprite: spr_enemy_sporeling    },
    ];
    var _stage_3_pool = [
        { name: "Steam Mech", atk: 5, def: 5, agi: 1, mag: 1, sprite: spr_enemy_steammech  },
        { name: "Artificer",  atk: 4, def: 2, agi: 2, mag: 4, sprite: spr_enemy_artificier },
        { name: "Outcast",    atk: 6, def: 2, agi: 2, mag: 2, sprite: spr_enemy_outcast    },
    ];

    switch (_room) {
        case rm_stage_2: return { pool: _stage_2_pool, bg_frame: 1 };
        case rm_stage_3: return { pool: _stage_3_pool, bg_frame: 2 };
        default:         return { pool: _stage_1_pool, bg_frame: 0 };
    }
}