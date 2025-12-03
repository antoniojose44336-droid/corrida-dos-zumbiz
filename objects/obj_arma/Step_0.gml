/* Faz a arma seguir o player
x = obj_player.x-3;
y = obj_player.y+20;

// Faz a arma rotacionar para apontar pro mouse
image_angle = point_direction(x, y, mouse_x, mouse_y);
// Se o botão esquerdo do mouse for clicado
if (mouse_check_button_pressed(mb_left)) {
    // Cria o tiro na posição da arma
    var tiro = instance_create_layer(x, y, layer, obj_tiro);
    
    // Faz o tiro ir na direção do mouse
    tiro.direction = point_direction(x, y, mouse_x, mouse_y);
    tiro.speed = 24; // velocidade do tiro
}
*/

if (global.menu_aberto) {
    image_speed = 0; // pausa a animação
    exit;            // pausa a lógica
} else {
    image_speed = 1; // anima normalmente
}


// Faz a arma seguir o player

x = obj_player.x - 7;
y = obj_player.y + 20;

// Faz a arma rotacionar para apontar pro mouse
image_angle = point_direction(x, y, mouse_x, mouse_y);

// Corrige inversão quando o mouse está à esquerda
if (mouse_x < x) {
    image_yscale = -1;
} else {
    image_yscale = 1;
}

// Se o botão esquerdo do mouse for clicado
if (mouse_check_button(mb_left)) {
    // Cria o tiro na posição da arma
    var tiro = instance_create_layer(x, y-15, layer, obj_tiro);

    // Faz o tiro ir na direção do mouse
    tiro.direction = point_direction(x, y, mouse_x, mouse_y);
    tiro.speed = 24; // velocidade do tiro
}
if (obj_player.morrendo = true){
instance_destroy(other)
}