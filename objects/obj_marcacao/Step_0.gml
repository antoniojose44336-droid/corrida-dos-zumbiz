// STEP EVENT
pisca_timer += pisca_vel;
image_alpha = abs(sin(pisca_timer * 2)); // piscar



// concertar:------------------
/*if obj_boss.ataque_tipo = 2{
sprite_index = spr_marcacao_lateral
}
if obj_boss.ataque_tipo = 1{
sprite_index = spr_marcacao
}-------------------*/ 




/*if (instance_exists(obj_player)) {
    x = obj_player.x;
    y = obj_player.y-40;
    depth = obj_player.depth - 1;
}*/

if obj_player.morrendo = true{instance_destroy()}