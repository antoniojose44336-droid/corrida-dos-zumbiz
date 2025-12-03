function create_trail_particle() {
    // Cria a partícula
    var part = instance_create_depth(x, y, depth - 1, obj_trail_particle);
    
    // Define direção oposta ao movimento
    var opposite_dir = point_direction(0, 0, hspeed, vspeed) + 180;
    
    // Configura a partícula
    with (part) {
        direction = opposite_dir;
        speed = random_range(0.5, 2);
        image_xscale = random_range(0.3, 0.6);
        image_yscale = image_xscale;
        image_alpha = random_range(0.4, 0.6);
        life = room_speed * 1.5;
        max_life = life;
    }
}