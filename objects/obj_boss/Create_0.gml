// Variáveis de dano
dano_timer = 0;
dano_explosao_cooldown = 0; // cooldown da explosão
executar_ataque = false;

// Vida
vida = 500;
vida_maxima = 500;

// Sistema de ataque
alarm[0] = room_speed * 2; 
modo_ataque = 0; // 0 = nada | 1 = pedra cima | 2 = pedra player

// Sprites
sprite_index = spr_boss_idle;
atk_pre_timer = 0; // conta o pré-ataque
