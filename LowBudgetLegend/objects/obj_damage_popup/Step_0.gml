x += hsp;
y += vsp;

if (use_typewriter) {
    if (visible_chars < string_length(text)) {
        char_timer += char_speed;

        while (char_timer >= 1 && visible_chars < string_length(text)) {
            visible_chars += 1;
            char_timer -= 1;
        }
    }
}

life -= 1;

if (life <= 0) {
    instance_destroy();
}