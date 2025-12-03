// ---------- CRIAR CÂMERA ----------

// Tamanho da câmera (área visível)
var cam_w = 1300;
var cam_h = 740;

// Cria a câmera
global.cam = camera_create_view(0, 0, cam_w, cam_h, 0, -1, 0, 0, cam_w, cam_h);

// Ativa e aplica na viewport 0
view_enabled = true;
view_set_camera(0, global.cam);

// Faz a viewport ocupar a tela inteira
view_set_wport(0, display_get_width());
view_set_hport(0, display_get_height());
