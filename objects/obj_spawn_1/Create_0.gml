// Alarm[0] Event do obj_spawn
// Cria o objeto inimigo na posição do obj_spawn
instance_create_layer(x, y, "Instances", obj_inimigo_esc);

// Reativa o alarme para continuar em loop
alarm[0] = choose(room_speed * 1, room_speed * 0.2, room_speed * 3);
