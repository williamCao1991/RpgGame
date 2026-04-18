x += hsp;
y += vsp;

life -= 1;

if (life <= 0) {
    instance_destroy();
}