if (keyboard_check_pressed(vk_shift)){
room_goto_next()
}
if (global.menu_aberto) {
    image_speed = 0; // pausa a animação
    exit;            // pausa a lógica
} else {
    image_speed = 1; // anima normalmente
}

#region controles
if (!morrendo) { // só controla se não estiver morrendo
    key_right = keyboard_check(ord("D")); // direita
    key_left  = keyboard_check(ord("A")); // esquerda
    key_jump  = keyboard_check(vk_space); // pulo
} else {
    key_right = 0;
    key_left  = 0;
    key_jump  = 0;
}
#endregion

#region movimentação
if (!morrendo) { // só se mover se não estiver morrendo
    var move = key_right - key_left;
    hspd = move * (spd + 7);
    vspd = vspd + grv;

    // troca de sprite dependendo do movimento
    if (hspd != 0) {
        image_xscale = sign(hspd);
        sprite_index = spr_andando; // andando
    } else {
        sprite_index = spr_parado;  // parado
    }

    // COLISÃO HORIZONTAL
    if place_meeting(x+hspd, y, obj_piso) {
        while (!place_meeting(x+sign(hspd), y, obj_piso)) {
            x += sign(hspd);
        }
        hspd = 0;
    }
    x += hspd;

    // COLISÃO VERTICAL
    if place_meeting(x, y+vspd, obj_piso) {
        while (!place_meeting(x, y+sign(vspd), obj_piso)) {
            y += sign(vspd);
        }
        vspd = 0;
    }
    y += vspd;
} else {
    // PLAYER MORRENDO: aplica gravidade e colisão com chão
    hspd = 0;           // sem movimento horizontal
    vspd += grv;        // gravidade continua
    if place_meeting(x, y+vspd, obj_piso) {
        while (!place_meeting(x, y+sign(vspd), obj_piso)) {
            y += sign(vspd);
        }
        vspd = 0;       // para quando encosta no chão
    }
    y += vspd;
}
#endregion

#region pulo
if (!morrendo) {
    if place_meeting(x, y+1, obj_piso) and key_jump {
       audio_play_sound(Jump,1,false)
       vspd -= 16;     
    }
}
#endregion

#region morte quando o player colide com inimigos
if (!morrendo) {
    if place_meeting(x,y,obj_inimigo) {
        vida -= 1;
    }
    if place_meeting(x,y,obj_inimigo_esc) {
        vida -= 1;
    }
}

// quando a vida acaba
if (vida < 1 && !morrendo) {
    morrendo = true; // ativa estado de morte
    sprite_index = spr_morrendo;
    image_speed = 1; // animação normal
    alarm[0] = room_speed * 3; // espera 3 segundos
}
#endregion

#region criação da granada na mão
// Só cria granada se o player tiver e ainda não existir uma instância na mão
if (global.tem_granada && !instance_exists(obj_granada)) {
    var g = instance_create_layer(x + 3, y - 20, "Instances", obj_granada);
    g.tem_lancada = false;
}
#endregion
#region preguiça de arrumar a tela na sala 1 8===D
if room = salaplay{
audio_stop_sound(msc_jogo);

}