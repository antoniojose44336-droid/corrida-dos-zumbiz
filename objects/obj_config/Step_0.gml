no_parallax = true;
 if global.menu_aberto = true{
 
 sprite_index = botao_config }
 else{sprite_index = noone }
 //efeito no cursor 
if place_meeting(x,y,obj_cursor){
image_yscale =+ 1.2
image_xscale =+ 1.2
}
else {
image_xscale = t_x
image_yscale = t_y
}
