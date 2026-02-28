// Horizontal
x_speed = 0;

if (keyboard_check(vk_right)) {
    x_speed = movement_speed;
    image_xscale = -1;
} 
else if (keyboard_check(vk_left)) {
    x_speed = -movement_speed;
    image_xscale = 1;
}

// Ground check (parent oSolid sirve para hijos como oPlataformer)
var on_ground = place_meeting(x, y + 1, oSolid);

// Jump (ANTES de mover)
if (on_ground && keyboard_check_pressed(vk_up)) {
    y_speed = -jump_speed;
}

// Gravity
if (!on_ground) {
    y_speed += grav;
} else if (y_speed > 0) {
    y_speed = 0;
}

// Move (DESPUÉS de calcular velocidades)
move_and_collide(x_speed, y_speed, oSolid);

// Muerte
if (place_meeting(x, y, oSpikes)) room_restart();

if (y > room_height || y < 0 || x > room_width || x < 0) room_restart();