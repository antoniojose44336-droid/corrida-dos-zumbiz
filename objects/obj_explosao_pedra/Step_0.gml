if (global.menu_aberto) {
    image_speed = 0; // pausa a animação
    exit;            // pausa a lógica
} else {
    image_speed = 1; // anima normalmente
}

image_blend = c_red