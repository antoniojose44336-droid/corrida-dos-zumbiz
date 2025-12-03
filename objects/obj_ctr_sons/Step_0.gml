#region não precisa modificar
/* Coloque isso no Step de um objeto controlador (ex: obj_controller)

if (global.menu_aberto) {
    // Reduz o volume do som para 30%
    audio_sound_gain(msc_jogo, 0.3, 0.2); // 0.2 = tempo de transição suave
} else {
    // Volta o volume para 100%
    audio_sound_gain(msc_jogo, 1, 0.2);
}*/
#endregion
#region volume controlado pelo slider
var _s = instance_find(obj_slider_sons, 0);

if (instance_exists(_s)) {
    // volume = valor (0 a 1)
    audio_sound_gain(Hit, _s.valor, 0.05);
	audio_sound_gain(Jump, _s.valor, 0.05);
	audio_sound_gain(snd_coleta, _s.valor, 0.05);
	audio_sound_gain(snd_select, _s.valor, 0.05);
	audio_sound_gain(som_tiro, _s.valor, 0.05);
	audio_sound_gain(explosofodasstica, _s.valor, 0.05);
}

#endregion
