audio_stop_sound(msc_jogo)
spd = 3;
pocao = 0;
vspd = 0;
hspd = 0;
grv = 0.4;
vida = 3;
morrendo = false;
// Create Event do obj_player ou de um controlador do jogo
global.tem_granada = false; // inicializa a variável global

window_set_size(1920 , 1080);
window_set_position(0,0)
audio_play_sound(msc_jogo,1,false)