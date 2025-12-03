modo_ataque = irandom_range(0, 2);
alarm[0] = room_speed * 2;

// Se for ataque 1 ou 2, inicia pré-ataque
if (modo_ataque == 1 || modo_ataque == 2) {
    atk_pre_timer = room_speed * 0.5; // 0.5 segundos antes
    sprite_index = spr_boss_atk;      // mesma animação para ambos
}
