// Só cria nova granada na mão se o player não tiver
if (!global.tem_granada) {
    global.tem_granada = true;
    instance_create_layer(obj_player.x, obj_player.y - 20, layer, obj_granada);
}

// Remove o objeto de coleta
	instance_destroy();
audio_play_sound(snd_coleta,1,false)