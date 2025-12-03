// CREATE EVENT
if (instance_exists(obj_player)) {
    x = obj_player.x;
    y = obj_player.y-40;
    depth = obj_player.depth - 1;
}
// mudar no step pra reconhecer se o ataque vem no x  ou no y 

image_alpha = 1;
pisca_timer = 0;
pisca_vel = 0.1;
depth = obj_player.depth - 1;
alarm[0] = room_speed * 1; // dura 1s
