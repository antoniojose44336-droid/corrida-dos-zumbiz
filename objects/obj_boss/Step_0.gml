// ----------------------------
// DANO POR TIRO
// ----------------------------
if place_meeting(x, y, obj_tiro) {
    var tiro = instance_place(x, y, obj_tiro);
    audio_play_sound(Hit, 1, false);

    if (tiro != noone) {
        instance_destroy(tiro);
        vida -= 1;
        dano_timer = 10;
    }
}

// Efeito vermelho quando leva dano
if (dano_timer > 0) {
    dano_timer -= 1;
    image_blend = c_red;
} else {
    image_blend = c_white;
}

// ----------------------------
// COOLDOWN DA EXPLOSÃO
// ----------------------------
if (dano_explosao_cooldown > 0) {
    dano_explosao_cooldown -= 1;
}

// ----------------------------
// PRÉ-ANIMAÇÃO DE ATAQUE
// ----------------------------
if (atk_pre_timer > 0) {
    atk_pre_timer -= 1;

    // A MESMA animação para ataque 1 e 2
    sprite_index = spr_boss_atk;

    // Quando chegar a zero, dispara o ataque
    if (atk_pre_timer == 0) {
        executar_ataque = true;
    }
}
else {
    // Se não está no pré-ataque e não está disparando ataque,
    // fica em idle
    if (!executar_ataque) {
        sprite_index = spr_boss_idle;
    }
}

// ----------------------------
// EXECUTAR ATAQUE (DEPOIS DA ANIMAÇÃO)
// ----------------------------
if (executar_ataque) {
    executar_ataque = false;

    switch (modo_ataque) {

        case 1: // ATACA PRA CIMA
            var p1 = instance_create_layer(x, y, "Instances", obj_pedra);
            p1.direction = 90;
            p1.speed = 10;
            p1.ataque_tipo = 1;
        break;

        case 2: // ATACA NA DIREÇÃO DO PLAYER
            var p2 = instance_create_layer(x, y, "Instances", obj_pedra);
            p2.ataque_tipo = 2;
        break;
    }
}

// ----------------------------
// MORTE
// ----------------------------
if (vida <= 0) {
    for (var i = 0; i < 10; i++) {
        instance_create_layer(x, y, "Instances", obj_particula);
    }
    instance_destroy();
}
