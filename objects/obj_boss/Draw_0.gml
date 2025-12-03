draw_self();

// Barra
var bar_width = 80;
var bar_height = 6;
var bar_x = x - bar_width / 2;
var bar_y = y - 175;

var hp_perc = vida / vida_maxima;
var hp_w = bar_width * hp_perc;

// borda
draw_set_color(c_black);
draw_rectangle(bar_x - 1, bar_y - 1, bar_x + bar_width + 1, bar_y + bar_height + 1, false);

// fundo
draw_set_color(make_color_rgb(50, 50, 50));
draw_rectangle(bar_x, bar_y, bar_x + bar_width, bar_y + bar_height, true);

// vida
if (hp_w > 0) {
    draw_set_color(make_color_rgb(255 * (1 - hp_perc), 255 * hp_perc, 0));
    draw_rectangle(bar_x, bar_y, bar_x + hp_w, bar_y + bar_height, true);
}

// texto
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_text(x, bar_y - 12, string(round(vida)) + "/" + string(vida_maxima));
