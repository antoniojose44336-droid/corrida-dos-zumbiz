// Reduz a vida da partícula
life -= 1;

// Se a partícula morreu, destrua-a
if (life <= 0) {
    instance_destroy();
    exit;
}

// Calcula o progresso da vida (0 a 1)
var life_progress = life / max_life;

// Diminui a opacidade conforme a vida
image_alpha = life_progress * 0.8;

// Diminui o tamanho conforme a vida
var scale_factor = life_progress * 0.5;
image_xscale = scale_factor;
image_yscale = scale_factor;

// Desacelera a partícula gradualmente
speed *= 0.95;

// Para partículas muito lentas
if (speed < 0.1) {
    speed = 0;
}