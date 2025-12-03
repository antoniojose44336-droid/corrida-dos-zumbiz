// Se o player estiver morto, destrói a granada
if (obj_player.morrendo) {
    instance_destroy();
}

// GRANADA NA MÃO
if (!tem_lancada) {
    // Segue o player
    x = obj_player.x + 3;
    y = obj_player.y - 20;

    // Rotaciona para o mouse
    image_angle = point_direction(x, y, mouse_x, mouse_y);
    image_yscale = (mouse_x < x) ? -1 : 1;

    // Lança a granada com botão direito
    if (mouse_check_button_pressed(mb_right)) {
        tem_lancada = true;       // agora está lançada
        speed = 16;
        direction = point_direction(x, y, mouse_x, mouse_y);

        // Player perde a granada da mão
        global.tem_granada = false;
    }
}

// GRANADA LANÇADA
if (tem_lancada) {
    // Movimento
    x += lengthdir_x(speed, direction);
    y += lengthdir_y(speed, direction);

    // Colisão com o chão
    if (place_meeting(x, y, obj_piso)) {
        instance_create_layer(x, y, layer, obj_explosao);
        instance_destroy();
    }

    // Colisão com inimigos normais
    var inimigo = instance_place(x, y, obj_inimigo);
    if (inimigo != noone) {
        instance_create_layer(x, y, layer, obj_explosao);
        with (inimigo) {
            instance_destroy();
        }
        instance_destroy();
    }

    // Colisão com inimigos especiais
    var inimigo_esc = instance_place(x, y, obj_inimigo_esc);
    if (inimigo_esc != noone) {
        instance_create_layer(x, y, layer, obj_explosao);
        with (inimigo_esc) {
            instance_destroy();
        }
        instance_destroy();
    }
}
