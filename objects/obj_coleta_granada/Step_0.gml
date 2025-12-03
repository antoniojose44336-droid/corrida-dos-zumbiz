// Se o player encostar na granada dropada
if (place_meeting(x, y, obj_player)) {
    global.tem_granada = true; // agora o player tem granada na mão
    instance_destroy();         // remove do chão
}

// Aplica gravidade
vspd += grv;

// Move o objeto
y += vspd;

// Limita a posição máxima
if (y > 573) {
    y = 573;   // trava na posição 573
    vspd = 0;  // zera a velocidade vertical ao bater no "chão"
}
if (global.menu_aberto) {
    image_speed = 0; // pausa a animação
    exit;            // pausa a lógica
} else {
    image_speed = 1; // anima normalmente
}

