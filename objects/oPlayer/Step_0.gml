y_speed+=gravity_acceleration;

if keyboard_check(vk_right) or  keyboard_check(ord("D")) {
	if (x_speed < 0) {
		x_speed = min(x_speed + braking_acceleration, 0)
	} else {
		x_speed += movement_acceleration;
	}
} else if keyboard_check(vk_left) or  keyboard_check(ord("A")) {
	if (x_speed > 0) {
		x_speed = max(x_speed - braking_acceleration, 0)
	} else {
		x_speed -= movement_acceleration;
	}
} else {
	if (x_speed < 0) {
		x_speed = min(x_speed + braking_acceleration, 0)
	} else if (x_speed > 0) {
		x_speed = max(x_speed - braking_acceleration, 0)
	}
}

if (place_meeting(x, y+1, oSolid)) {
	if keyboard_check_pressed(vk_space) {
		y_speed = -5;
	} else {
		y_speed = 0;
	}
}

if (place_meeting(x, y, oSpike) || y > 500) {
    room_restart()
}

if (place_meeting(x, y, oFinish)) {
	if (current_level == 0) {
		room_goto(Level1)
	} else if (current_level == 1) {
		room_goto(End)
	}
}

x_speed = clamp(x_speed, -walk_speed, walk_speed)

move_and_collide(x_speed, y_speed, oSolid);