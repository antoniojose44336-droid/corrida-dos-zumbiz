// Somente toma dano se cooldown zerado
if (dano_explosao_cooldown <= 0) {

    vida -= 100;
    dano_timer = 15;
    dano_explosao_cooldown = room_speed; // 1 segundo de imunidade

    if (vida <= 0) {
        for (var i = 0; i < 10; i++) {
            instance_create_layer(x, y, "Instances", obj_particula);
        }
        OBJ_PONTUACAO.morto_pelo_player +=1;
    }
}

// a explosão não é destruída automaticamente
