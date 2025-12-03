x = mouse_x;
y = mouse_y;

if room = (Room1) or (Room2){
	e_mira = true;
	sprite_index =  cursor_mira;
	
if global.menu_aberto = true{
e_mira = false;
sprite_index = cursor_spr
}
else{
sprite_index =  cursor_mira
e_mira = true;
}

}
// Step ou Create
window_set_cursor(cr_none)
//------------MOUSE FODÃO---------------//
// ----- TIRO (COR VERMELHA + GIRO FORTE) -----

if global.menu_aberto{

e_mira = false}
if (e_mira && mouse_check_button_pressed(mb_left)) {

    image_blend = c_red;
    cor_timer = 0.5;

    // giro mais forte (ajuste o valor aqui)
    rot = 50; 
}

// ----- VOLTA SUAVE -----
rot = lerp(rot, 0, 0.1);  // suavidade maior
image_angle = rot;
if global.menu_aberto = true{
rot = lerp(rot, 0, 1);  // suavidade maior
image_angle = rot;}

else{
rot = lerp(rot, 0, 0.1);  // suavidade maior
image_angle = rot;}


// ----- CONTROLE DE COR -----
if (cor_timer > 0) {
    cor_timer -= delta_time / 100000;
    if (cor_timer <= 0) {
        if (global.tem_granada) image_blend = c_green;
        else image_blend = c_white;
    }
}

if (cor_timer <= 0) {
    if (global.tem_granada) image_blend = c_green;
    else image_blend = c_white;
}
if room = salaplay {
e_mira = false;
}