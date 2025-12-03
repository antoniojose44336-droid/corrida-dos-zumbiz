if (dano_timer > 0) {
    draw_set_color(c_red); // fica vermelho
} else {
    draw_set_color(c_white); // cor normal
}

draw_self(); // desenha o sprite
draw_set_color(c_white); // reseta cor pra não afetar outros objetos
