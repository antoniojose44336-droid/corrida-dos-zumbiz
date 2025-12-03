/// @description Insert description here
/// You can write your code in this editor

valor = 0.5;
cor_bolinha = c_white 
//Função para desenhar o slider
desenha_slider = function()
{
    //Me desenhando
    draw_self();

    //Definindo a posição X da bolinha
    var _x_bolinha = x + (sprite_width * valor);
	
	
// desenhando a parte preenchida do slider
draw_sprite_part_ext(sprite_index, 0, 0, 0, sprite_width *  valor,sprite_height, x, y - sprite_yoffset, 1, 1, c_aqua, 1 );


    //Desenhando a bolinha do slider
    draw_sprite_ext(spr_bolinha_slider, 0, _x_bolinha, y, 1, 1, 0, cor_bolinha, 1);
};

//alterando o valor 
altera_valor = function() 
{
	
	//var de controle pra saber se eu posso "mover" o valor
	
	static _mover = false;
	
	
//checando se o mouse está na bolinhazinha 
var _bolinha_x_ = x + (sprite_width * valor);


var _bolinha_y  = y;
var _margem = 3;
//checando se o mouse está poor cima do slider
var  _mouse_sobre = point_in_rectangle(mouse_x,mouse_y,bbox_left - _margem,bbox_top - _margem,bbox_right + _margem,bbox_bottom + _margem);
var _mouse_click = mouse_check_button(mb_left);
var _mouse_press = mouse_check_button_pressed(mb_left)

//testando se o mouse ta por cima mesmo nessa bagaça
if (_mouse_sobre)
{
 
 ///image_blend = c_red
if (_mouse_press){
_mover = true;
}

}
else
{

// image_blend = c_blue
}

if (_mover){

//alterando o valor de fato
if (_mouse_click){	
	
valor = (mouse_x - x) / sprite_width
//limite do valor : 0 e 1
valor = clamp(valor,0,1)
}
else {
_mover = false;
   }
}


	
}