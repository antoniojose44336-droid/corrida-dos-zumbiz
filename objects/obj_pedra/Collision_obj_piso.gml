// COLLISION EVENT (com obj_piso)
var e = instance_create_layer(x, y, "Instances", obj_explosao_pedra);
e.mask_index = mask_index; // explosão com mesma colisão
instance_destroy();
