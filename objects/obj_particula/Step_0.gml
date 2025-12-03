life -= 1;
image_alpha = life / 30;

if (life <= 0) {
    instance_destroy();
}
