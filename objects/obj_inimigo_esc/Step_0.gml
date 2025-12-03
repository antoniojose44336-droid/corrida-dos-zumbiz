/*Dano ao levar tiro
if place_meeting(x, y, obj_tiro) {
    var tiro = instance_place(x, y, obj_tiro);
    audio_play_sound(Hit, 1, false)
    if (tiro != noone) {
        instance_destroy(tiro); // destrói o tiro
        vida -= 1;
        dano_timer = 10; // meio segundo (60fps)
    }
}

// Timer do dano
if (dano_timer > 0) {
    dano_timer -= 1;
    image_blend = c_red; // fica vermelho
} else {
    image_blend = c_white; // volta ao normal
}

// Se morrer
if (vida < 1) {
    for (var i = 0; i < 10; i++) {
        instance_create_layer(x, y, "Instances", obj_particula);
    }
    
    // Chance de 50% de criar granada
    if (random(1) < 0.5) {
        instance_create_layer(x, y-14, "Instances", obj_coleta_granada);
    }
    
    instance_destroy();
}

// Movimento
x += 5;
*/
// Dano ao levar tiro
if (global.menu_aberto) {
    image_speed = 0; // pausa a animação
    exit;            // pausa a lógica
} else {
    image_speed = 1; // anima normalmente
}

if place_meeting(x, y, obj_tiro) {
    var tiro = instance_place(x, y, obj_tiro);
    audio_play_sound(Hit, 1, false)
    if (tiro != noone) {
        instance_destroy(tiro); // destrói o tiro
        vida -= 1;
        dano_timer = 10; // meio segundo (60fps)
    }
}

// Timer do dano
if (dano_timer > 0) {
    dano_timer -= 1;
    image_blend = c_red; // fica vermelho
} else {
    image_blend = c_white; // volta ao normal
}

// Se morrer
if (vida < 1) {
    for (var i = 0; i < 10; i++) {
        instance_create_layer(x, y, "Instances", obj_particula);
		
    }
		OBJ_PONTUACAO.morto_pelo_player +=01;
    instance_destroy();
}

// Movimento
x += 5;
