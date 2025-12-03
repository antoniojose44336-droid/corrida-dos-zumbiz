vida = -1;
dano_timer = 30;

if (vida < 1) {
    for (var i = 0; i < 10; i++) {
        instance_create_layer(x, y, "Instances", obj_particula);
	

    }
		OBJ_PONTUACAO.morto_pelo_player +=1
    instance_destroy();
}
