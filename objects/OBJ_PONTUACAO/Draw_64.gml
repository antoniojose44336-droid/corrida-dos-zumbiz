draw_self();
draw_sprite(icone, 0, x - 15, y - 15);
draw_set_color(c_red);
draw_set_font(Font1);
draw_text(x, y, string(morto_pelo_player));

if (global.tem_granada) {
    draw_sprite(spr_granada, 0, x + 75, y - 15)};

