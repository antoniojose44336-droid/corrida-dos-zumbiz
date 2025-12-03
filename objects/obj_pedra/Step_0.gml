// STEP EVENT
switch (ataque_tipo) {

    // --- ATAQUE 1: sobe e cai ---
    case 1:
        if (estado == "inicial") {
            vel_y = -10;
            estado = "subindo";
        }

        if (estado == "subindo") {
            y += vel_y;

            if (y < 0) {
                estado = "caindo";

                if (instance_exists(obj_player)) {
                    var m = instance_create_layer(obj_player.x, obj_player.y, "Instances", obj_marcacao);
                    m.x = obj_player.x;
                    m.y = obj_player.y;
                }

                x = obj_player.x;
                vel_y = 0;
                grav = 1;
            }
        }

        if (estado == "caindo") {
            vel_y += grav;
            y += vel_y;
        }
    break;

    // --- ATAQUE 2: horizontal na altura do player ---
    case 2:
        if (estado == "inicial") {
            if (instance_exists(obj_player)) {
                // define a Y da pedra igual à altura do player
                y = obj_player.y -15;

                // direção horizontal para o player
                var dir = sign(obj_player.x - x);
                vel_x = 7 * dir;

                // cria marcação no player
                var m = instance_create_layer(obj_player.x, obj_player.y, "Instances", obj_marcacao);
                m.x = obj_player.x;
                m.y = obj_player.y;

                estado = "voando";
            }
        }

        if (estado == "voando") {
            x += vel_x;
        }
    break;
}
// Configurações do rastro
var trail_rate = 0.02; // Taxa de criação (partículas por frame)
var trail_chance = trail_rate * delta_time;

// Chance de criar uma partícula a cada frame
if (random(1) < trail_chance) {
    create_trail_particle();
}
