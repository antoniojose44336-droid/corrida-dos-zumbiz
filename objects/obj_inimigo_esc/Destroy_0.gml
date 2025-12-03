// Destroy Event do obj_inimigo

// Chance de 50% de criar granada ao ser destruído
if (random(1) < 0.3) {
    instance_create_layer(x, y-1000, "Instances", obj_coleta_granada);
}
