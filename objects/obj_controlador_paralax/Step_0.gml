// ---------- CENTRALIZAR NO PLAYER ----------

var px = obj_player.x;
var py = obj_player.y;

var cam_w = camera_get_view_width(global.cam);
var cam_h = camera_get_view_height(global.cam);

// Posição da câmera centralizada no player
var cam_x = px - cam_w * 0.5;
var cam_y = py - cam_h * 0.5;

// Limites da câmera
cam_x = clamp(cam_x, 0, room_width - cam_w);
cam_y = clamp(cam_y, 0, room_height - cam_h);

// Aplica posição da câmera
camera_set_view_pos(global.cam, cam_x, cam_y);

// ---------- PARALLAX ----------

// Velocidade de cada layer (quanto menor, mais distante e mais lento)
var speed1 = 0.02; // fundo mais distante
var speed2 = 0.05; // fundo do meio
var speed3 = 0.08; // fundo mais próximo
// VALOCIDADE VERTICAL 
var speed1Y = 0.05; // fundo mais distante
var speed2Y = 0.03 // fundo do meio
var speed3Y = 0.02; // fundo mais próximo
// Inicializa posição anterior do player e posição inicial das layers
if (!variable_instance_exists(id, "prev_px")) {
    prev_px = px;
    prev_py = py;
    layer_x("fundo1", layer_get_x("fundo1")); 
    layer_y("fundo1", 428);
    layer_x("fundo2", layer_get_x("fundo2")); 
    layer_y("fundo2", 438);
    layer_x("fundo3", layer_get_x("fundo3")); 
    layer_y("fundo3", 448);
}

// Calcula movimento do player
var dx = px - prev_px;
var dy = py - prev_py;
prev_px = px;
prev_py = py;

// Move as layers na direção inversa do player
layer_x("fundo1", layer_get_x("fundo1") - dx * speed1);
layer_y("fundo1", layer_get_y("fundo1") - dy * speed1Y);

layer_x("fundo2", layer_get_x("fundo2") - dx * speed2);
layer_y("fundo2", layer_get_y("fundo2") - dy * speed2Y);

layer_x("fundo3", layer_get_x("fundo3") - dx * speed3);
layer_y("fundo3", layer_get_y("fundo3") - dy * speed3Y);
// Corrige objetos marcados como "sem parallax"
with (all) {
    if (variable_instance_exists(id, "no_parallax") && no_parallax) {
        var vx = camera_get_view_x(global.cam);
        var vy = camera_get_view_y(global.cam);
        // Mantém o objeto fixo na tela (não segue a câmera nem o parallax)
        x = vx + xstart;
        y = vy + ystart;
    }
}

