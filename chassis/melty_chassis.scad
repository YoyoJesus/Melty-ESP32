// Millimeters. Origin is the spin center at the floor underside. X is the drive axis, +Y is the battery side.
part = "body"; // [body, lid, tooth, tooth_dxf, tooth_cover, lock_box, lock_preview, assembly]

/* [Assembly preview] */
preview_lid_lift = 0;
preview_component = "all"; // [all, body, lid, tooth, motor, wheel, hub, battery, esp32, receiver, esc, imu, switch, led, screws, nuts, inserts, wiring, connector]
vendor_cad_dir = "";

/* [Shell] */
overall_diameter = 128;
overall_height = 34;
wall_thickness = 4;
floor_thickness = 2;
lid_thickness = 2.4;

/* [Drive] */
wheel_diameter = 41.275; // BaneBots T40 1-5/8 in
wheel_tread_width = 10.16;
wheel_width = 14; // MEASURE: installed wheel and hub envelope
wheel_offset = 6.5; // MEASURE: gearbox face to nearest part of wheel or hub
wheel_clearance = 1.5;
motor_face_x = 26;
motor_offset_y = 13.5;
motor_diameter = 22;
motor_length = 46.5;
motor_terminal_length = 5; // MEASURE: terminals and solder joints behind the can
motor_shaft_diameter = 4; // MEASURE: confirm the 4 or 6 mm variant
motor_shaft_length = 24;
motor_boss_diameter = 9; // MEASURE: largest pilot, bearing boss or shaft feature through mount
motor_bolt_circle = 18;
motor_bolt_angle = 45; // MEASURE: hole clocking with terminals in the desired position
motor_bolt_hole = 2.3;
motor_plate_thickness = 4;
motor_plate_width = 26;
cradle_width = 21;

/* [Weapon] */
tooth_angle = -6;
tooth_thickness = 6.35; // 1/4 in plate
tooth_width = 18;
tooth_reach = 10;
tooth_tip_width = 10;
tooth_tab_inner = 50;
tooth_bolt_inset = 6;
tooth_bolt_spacing = 11;
tooth_bolt_hole = 3.4;
pillar_width = 24;
tooth_nut_trap_depth = 6.6; // MEASURE: sets nut height for M3 x 30 countersunk bolts
nut_trap_across_flats = 5.7;
tooth_bolt_length = 30;
lid_screw_length = 6;
motor_screw_length = 7; // MEASURE: Gecko face screw size and thread depth
xt30_size = [16, 10, 5.2]; // MEASURE: mated XT30 pair envelope

/* [Battery and electronics] */
battery_size = [45, 24, 21]; // MEASURE: Tattu 450 mAh 3S wrapped pack, [length, width, height]
battery_y = 40.5;
battery_pad = 1;
strap_width = 6; // MEASURE: installed strap or tie width
strap_passage = 2.6; // MEASURE: strap thickness and clearance for threading
strap_recess = 0.8;
esp_size = [49.5, 8, 27.94]; // MEASURE: headerless DevKitC V4 on its long edge, with room for soldered wires
esp_y = -29.6;
receiver_size = [47, 15, 26.2]; // FS-iA6B standing on edge
receiver_y = -43.1;
rib_thickness = 1.6;
rib_height = 6;
esc_size = [18, 24, 5];
esc_position = [37, -23];
electronics_fit = 0.6;

/* [Lid hardware] */
accelerometer_radius = 10;
imu_hole_pitch = 15.2; // MEASURE: GY-521 hole spacing across the board
imu_chip_from_holes = [0, 8.6]; // MEASURE: chip center from the midpoint of the mounting holes
imu_post_height = 1.2;
imu_lid_recess = 1.2;
imu_pilot_diameter = 2.1; // MEASURE: pilot for chosen PCB fasteners
switch_position = [-40, 24];
switch_access_diameter = 8; // MEASURE: screw head and driver clearance through lid
switch_mount_offset = [4.5, 8.2, 5.25]; // Repeat switch CAD, relative to actuation axis and top
led_position = [-50.75, 23.67];
led_diameter = 5.2; // MEASURE: LED lens diameter with fit allowance
led_boss_height = 4;
lid_post_angles = [60, 120, 240, 300];
lid_insert_diameter = 4; // MEASURE: hole size for chosen M3 heat-set insert
lid_insert_depth = 5; // MEASURE: insert length and installation clearance

/* [Hidden] */
$fn = 96;
eps = 0.02;
gearbox_length = 19.4;
motor_can_diameter = 20.5; // MEASURE: motor can diameter in the preview
hub_hex_width = 12.7;
imu_preview_size = [21, 16, 1.6];
switch_preview_size = [12.7, 7, 12.7];
radius = overall_diameter / 2;
inner_radius = radius - wall_thickness;
body_height = overall_height - lid_thickness;
axle_z = overall_height / 2;
tread_inner_x = motor_face_x + wheel_offset + wheel_width - wheel_tread_width;
tread_outer_x = motor_face_x + wheel_offset + wheel_width;
wheel_slot_half = sqrt(pow(wheel_diameter / 2 + wheel_clearance, 2) - pow(axle_z - floor_thickness, 2));
battery_pocket = [battery_size.x + 2 * battery_pad, battery_size.y + 2 * battery_pad];
lid_post_radius = inner_radius - 3.4;
lid_posts = [for (a = lid_post_angles) lid_post_radius * [cos(a), sin(a)]];
imu_holes_center = [-imu_chip_from_holes.x, -accelerometer_radius - imu_chip_from_holes.y];
tooth_angles = [tooth_angle, tooth_angle + 180];
tooth_bolt_u = tooth_tab_inner + tooth_bolt_inset;

assert(part == "body" || part == "lid" || part == "tooth" || part == "tooth_dxf" || part == "tooth_cover" || part == "lock_box" || part == "lock_preview" || part == "assembly", "Select body, lid, tooth, tooth_dxf, tooth_cover, lock_box, lock_preview, or assembly.");
assert(wheel_diameter > overall_height, "Tread must clear both faces.");
assert(norm([tread_outer_x + wheel_clearance, motor_offset_y + wheel_diameter / 2 + wheel_clearance]) < inner_radius,
       "Wheels must sit inside the wall.");
assert(tooth_tab_inner * sin(tooth_angle) + pillar_width / 2 * cos(tooth_angle)
       < motor_offset_y - motor_shaft_diameter / 2 - 1, "Motor shaft must clear the tooth pillar.");
assert(motor_face_x - motor_length - motor_terminal_length > -(motor_face_x + wheel_offset),
       "Motor terminals must clear the opposite wheel.");
assert(axle_z + motor_diameter / 2 + imu_post_height + imu_preview_size.z + 1.2 < body_height + imu_lid_recess,
       "GY-521 must clear the motor under the lid.");
assert(floor_thickness + esp_size.z < body_height, "ESP32 must fit under the lid.");
assert(norm([receiver_size.x / 2 + electronics_fit, receiver_y - receiver_size.y / 2 - electronics_fit]) < inner_radius - 1,
       "Receiver must fit inside the wall.");
assert(norm([esc_position.x + esc_size.x / 2, esc_position.y - esc_size.y / 2]) < inner_radius - 1, "ESC must fit inside the wall.");
assert(floor_thickness + battery_size.z + battery_pad + strap_recess < body_height, "Battery must fit under the lid.");
assert(accelerometer_radius >= 2 && accelerometer_radius <= 100, "Firmware radiusM range is 2 to 100 mm.");

module at_tooth(angle) {
    rotate(angle) children();
}

module wheel_slots(z0, h) {
    for (a = [0, 180])
        rotate(a)
            translate([tread_inner_x - wheel_clearance, motor_offset_y - wheel_slot_half, z0])
                cube([tread_outer_x - tread_inner_x + 2 * wheel_clearance, 2 * wheel_slot_half, h]);
}

module corner_stops(size, height, corner_length) {
    for (x_side = [-1, 1], y_side = [-1, 1])
        scale([x_side, y_side, 1])
            translate([size.x / 2 - corner_length, size.y / 2 - corner_length, floor_thickness - eps])
                difference() {
                    cube([corner_length + 2, corner_length + 2, height + eps]);
                    translate([-eps, -eps, -eps]) cube([corner_length + eps, corner_length + eps, height + 3 * eps]);
                }
}

module battery_strap_slots() {
    for (x = [-12, 12])
        translate([x - strap_width / 2, battery_y, 0]) {
            for (side = [-1, 1])
                translate([0, side * (battery_pocket.y / 2 + strap_passage / 2) - strap_passage / 2, -eps])
                    cube([strap_width, strap_passage, floor_thickness + 2 * eps]);
            translate([0, -battery_pocket.y / 2 - strap_passage, -eps])
                cube([strap_width, battery_pocket.y + 2 * strap_passage, strap_recess + eps]);
        }
}

module motor_mount() {
    translate([0, motor_offset_y, 0]) {
        difference() {
            translate([motor_face_x, -motor_plate_width / 2, floor_thickness - eps])
                cube([motor_plate_thickness, motor_plate_width, body_height - floor_thickness + eps]);
            for (angle = [0:90:270])
                translate([motor_face_x - eps, motor_bolt_circle / 2 * cos(angle + motor_bolt_angle),
                           axle_z + motor_bolt_circle / 2 * sin(angle + motor_bolt_angle)])
                    rotate([0, 90, 0]) cylinder(d = motor_bolt_hole, h = motor_plate_thickness + 2 * eps, $fn = 24);
            translate([motor_face_x - eps, 0, axle_z])
                rotate([0, 90, 0])
                    cylinder(d = max(motor_boss_diameter, motor_shaft_diameter + 1),
                             h = motor_plate_thickness + 2 * eps, $fn = 40);
        }
        for (cradle = [[motor_face_x - 15, motor_diameter], [motor_face_x - 42, motor_can_diameter]])
            difference() {
                translate([cradle[0], -cradle_width / 2, floor_thickness - eps])
                    cube([9, cradle_width, axle_z - floor_thickness]);
                translate([cradle[0] - eps, 0, axle_z])
                    rotate([0, 90, 0]) cylinder(d = cradle[1] + 0.4, h = 9 + 2 * eps);
            }
    }
}

module tooth_pillar() {
    intersection() {
        translate([tooth_tab_inner, -pillar_width / 2, floor_thickness - eps])
            cube([inner_radius + 1 - tooth_tab_inner, pillar_width, body_height - floor_thickness + eps]);
        cylinder(r = radius - 0.5, h = body_height);
    }
}

module tooth_cuts(lid_cut) {
    for (v = [-1, 1] * tooth_bolt_spacing / 2)
        translate([tooth_bolt_u, v, -eps]) {
            cylinder(d = 3.3, h = overall_height + 2 * eps, $fn = 24);
            if (!lid_cut)
                cylinder(d = nut_trap_across_flats / cos(30), h = tooth_nut_trap_depth, $fn = 6);
            else
                translate([0, 0, overall_height - 1.7 + eps]) cylinder(d1 = 3.3, d2 = 6.6, h = 1.72, $fn = 24);
        }
    if (!lid_cut)
        translate([tooth_tab_inner - 0.5, -tooth_width / 2 - 0.2, axle_z - tooth_thickness / 2 - 0.15])
            cube([radius + 1 - tooth_tab_inner, tooth_width + 0.4, tooth_thickness + 0.3]);
}

module esp_receiver_ribs() {
    between = (esp_y - esp_size.y / 2 + receiver_y + receiver_size.y / 2) / 2;
    for (y = [between - rib_thickness / 2, receiver_y - receiver_size.y / 2 - electronics_fit / 2 - rib_thickness])
        for (x = [-21, 15])
            translate([x, y, floor_thickness - eps]) cube([6, rib_thickness, rib_height]);
}

module body() {
    difference() {
        union() {
            difference() {
                cylinder(r = radius, h = body_height);
                translate([0, 0, floor_thickness]) cylinder(r = inner_radius, h = body_height);
            }
            for (a = [0, 180]) rotate(a) motor_mount();
            for (a = tooth_angles) at_tooth(a) tooth_pillar();
            translate([0, battery_y, 0]) corner_stops(battery_pocket, 8, 7);
            esp_receiver_ribs();
            translate([esc_position.x, esc_position.y, 0])
                corner_stops([esc_size.x + electronics_fit, esc_size.y + electronics_fit], 3, 4);
            for (p = lid_posts)
                translate([p.x, p.y, floor_thickness - eps])
                    cylinder(d = 9, h = body_height - floor_thickness + eps, $fn = 40);
            translate([led_position.x, led_position.y, floor_thickness - eps])
                cylinder(d = led_diameter + 3.6, h = led_boss_height, $fn = 40);
        }
        wheel_slots(-eps, floor_thickness + 2 * eps);
        for (a = tooth_angles) at_tooth(a) tooth_cuts(false);
        for (p = lid_posts)
            translate([p.x, p.y, body_height - lid_insert_depth])
                cylinder(d = lid_insert_diameter, h = lid_insert_depth + eps, $fn = 24);
        battery_strap_slots();
        translate([led_position.x, led_position.y, -eps]) cylinder(d = led_diameter, h = led_boss_height + 3, $fn = 40);
    }
}

module lid() {
    difference() {
        union() {
            translate([0, 0, body_height]) cylinder(r = radius, h = lid_thickness);
            for (side = [-1, 1])
                translate([imu_holes_center.x + side * imu_hole_pitch / 2, imu_holes_center.y,
                           body_height + imu_lid_recess - imu_post_height])
                    cylinder(d = 5, h = imu_post_height + eps, $fn = 24);
            translate([switch_position.x - 7.5, switch_position.y + switch_mount_offset.y,
                       body_height - switch_mount_offset.z - 2.7])
                cube([15, 3.2, switch_mount_offset.z + 2.7 + eps]);
            translate([led_position.x, led_position.y, body_height - led_boss_height + eps])
                cylinder(d = led_diameter + 3.6, h = led_boss_height, $fn = 40);
        }
        wheel_slots(body_height - eps, lid_thickness + 2 * eps);
        for (a = tooth_angles) at_tooth(a) tooth_cuts(true);
        translate([imu_holes_center.x - 12, imu_holes_center.y - 3, body_height - eps])
            cube([24, 19, imu_lid_recess + eps]);
        for (p = lid_posts) {
            translate([p.x, p.y, body_height - eps]) cylinder(d = 3.3, h = lid_thickness + 2 * eps, $fn = 24);
            translate([p.x, p.y, overall_height - 1.7]) cylinder(d1 = 3.3, d2 = 6.6, h = 1.72, $fn = 24);
        }
        for (side = [-1, 1]) {
            translate([imu_holes_center.x + side * imu_hole_pitch / 2, imu_holes_center.y,
                       body_height + imu_lid_recess - imu_post_height - eps])
                cylinder(d = imu_pilot_diameter, h = imu_post_height + 0.6, $fn = 24);
            translate([switch_position.x + side * switch_mount_offset.x, switch_position.y + switch_mount_offset.y - eps,
                       body_height - switch_mount_offset.z])
                rotate([-90, 0, 0]) cylinder(d = 2.3, h = 3.2 + 2 * eps, $fn = 24);
        }
        translate([switch_position.x, switch_position.y, body_height - eps])
            cylinder(d = switch_access_diameter, h = lid_thickness + 2 * eps, $fn = 40);
        translate([led_position.x, led_position.y, body_height - led_boss_height - eps])
            cylinder(d = led_diameter, h = led_boss_height + lid_thickness + 2 * eps, $fn = 40);
    }
}

module tooth_profile() {
    difference() {
        polygon([
            [tooth_tab_inner, -tooth_width / 2], [radius, -tooth_width / 2],
            [radius + tooth_reach, -tooth_tip_width / 2], [radius + tooth_reach, tooth_tip_width / 2],
            [radius, tooth_width / 2], [tooth_tab_inner, tooth_width / 2]
        ]);
        for (v = [-1, 1] * tooth_bolt_spacing / 2)
            translate([tooth_bolt_u, v]) circle(d = tooth_bolt_hole, $fn = 24);
    }
}

module tooth() {
    linear_extrude(tooth_thickness) tooth_profile();
}

cover_wall = 2;
cover_fit = 0.4;

module tooth_cover() {
    half = tooth_width / 2 + cover_fit + cover_wall;
    outer = radius + tooth_reach + cover_fit + cover_wall;
    z0 = -cover_fit - cover_wall;
    h = tooth_thickness + 2 * (cover_fit + cover_wall);
    difference() {
        translate([radius - 2, -half, z0]) cube([outer - radius + 2, 2 * half, h]);
        translate([0, 0, -cover_fit]) linear_extrude(tooth_thickness + 2 * cover_fit)
            offset(delta = cover_fit) polygon([
                [radius - 3, -tooth_width / 2], [radius, -tooth_width / 2],
                [radius + tooth_reach, -tooth_tip_width / 2], [radius + tooth_reach, tooth_tip_width / 2],
                [radius, tooth_width / 2], [radius - 3, tooth_width / 2]
            ]);
        translate([0, 0, z0 - 1]) cylinder(r = radius + 0.3, h = h + 2, $fn = 240);
    }
}

box_wall = 2.4;
box_floor = 3;
box_lift = 8;
box_fit = 0.8;
box_ring = [55, 63];
box_rim = 14;
tread_drop = wheel_diameter / 2 - axle_z;
box_inner_r = radius + box_fit;
box_outer_r = box_inner_r + box_wall;
box_channel = [radius + tooth_reach + cover_fit + cover_wall + 1.5, tooth_width / 2 + cover_fit + cover_wall + 1];

module lock_box() {
    bottom = -box_lift - box_floor;
    difference() {
        translate([0, 0, bottom]) linear_extrude(box_rim - bottom) {
            circle(r = box_outer_r, $fn = 180);
            for (a = tooth_angles) rotate(a)
                translate([0, -box_channel[1] - box_wall]) square([box_channel[0] + box_wall, 2 * (box_channel[1] + box_wall)]);
        }
        translate([0, 0, -box_lift]) cylinder(r = box_inner_r, h = box_rim + box_lift + 1, $fn = 180);
        for (a = tooth_angles) rotate(a)
            translate([0, -box_channel[1], -box_lift]) cube([box_channel[0], 2 * box_channel[1], box_rim + box_lift + 1]);
    }
    translate([0, 0, -box_lift - eps]) difference() {
        cylinder(r = box_ring[1], h = box_lift + eps, $fn = 180);
        translate([0, 0, -1]) cylinder(r = box_ring[0], h = box_lift + 2, $fn = 180);
    }
}

assert(box_lift - tread_drop >= 3, "Treads would touch the lock box floor.");
assert(box_ring[0] > sqrt(pow(tread_outer_x, 2) + pow(motor_offset_y + sqrt(pow(wheel_diameter / 2, 2) - pow(axle_z, 2)), 2)),
    "Lock box ring sits under the part of a tread that hangs below the floor.");
assert(box_rim > axle_z - tooth_thickness / 2 - cover_fit - cover_wall, "Lock box rim is too low to key the covered teeth.");
assert(box_rim < overall_height - 6, "Lock box rim leaves too little of the robot to grab.");

module lock_preview() {
    color("#9aa4ad") body();
    color("#7c8791") lid();
    color("#ff6a13") for (a = tooth_angles) at_tooth(a) translate([0, 0, axle_z - tooth_thickness / 2]) tooth_cover();
    color("#ffd21f") lock_box();
}

module preview_item(name, tint) {
    if (preview_component == "all" || preview_component == name)
        color(tint) children();
}

module drive_side() {
    translate([motor_face_x, motor_offset_y, axle_z]) rotate([0, 90, 0]) children();
}

module preview_motors() {
    for (a = [0, 180])
        rotate(a)
            drive_side() {
                translate([0, 0, -motor_length]) cylinder(d = motor_can_diameter, h = motor_length - gearbox_length + eps);
                translate([0, 0, -gearbox_length]) cylinder(d = motor_diameter, h = gearbox_length);
                translate([0, 0, -eps]) cylinder(d = motor_shaft_diameter, h = motor_shaft_length + eps, $fn = 24);
            }
}

module preview_wheels() {
    for (a = [0, 180])
        rotate(a)
            drive_side()
                translate([0, 0, wheel_offset + wheel_width - wheel_tread_width])
                    difference() {
                        cylinder(d = wheel_diameter, h = wheel_tread_width);
                        translate([0, 0, -eps])
                            cylinder(d = hub_hex_width / cos(30) + 0.1, h = wheel_tread_width + 2 * eps, $fn = 6);
                    }
}

module preview_hubs() {
    for (a = [0, 180])
        rotate(a)
            drive_side()
                translate([0, 0, wheel_offset])
                    cylinder(d = hub_hex_width / cos(30), h = wheel_width, $fn = 6);
}

module preview_box(size, x, y, z) {
    translate([x - size.x / 2, y - size.y / 2, z]) cube(size);
}

module preview_battery() {
    preview_box(battery_size, 0, battery_y, floor_thickness + battery_pad);
}

module preview_esp32() {
    board_y = esp_y + esp_size.y / 2 - 4.7;
    preview_box([esp_size.x, 1.6, esp_size.z], 0, board_y - 0.8, floor_thickness);
    preview_box([25.5, 3.1, 18], -esp_size.x / 2 + 15, board_y + 1.55, floor_thickness + 5);
}

module preview_receiver() {
    preview_box(receiver_size, 0, receiver_y, floor_thickness);
}

module preview_esc() {
    preview_box(esc_size, esc_position.x, esc_position.y, floor_thickness);
}

module preview_imu() {
    z = body_height + imu_lid_recess - imu_post_height - imu_preview_size.z;
    if (vendor_cad_dir == "")
        preview_box(imu_preview_size, imu_holes_center.x, imu_holes_center.y + 5, z);
    else
        translate([imu_holes_center.x - 10.5, imu_holes_center.y - 3, z])
            import(str(vendor_cad_dir, "/gy521/gy-521-mpu6050.stl"));
}

module preview_switch() {
    if (vendor_cad_dir == "")
        preview_box(switch_preview_size, switch_position.x, switch_position.y, body_height - switch_preview_size.z);
    else
        translate([switch_position.x, switch_position.y, body_height - 6.35])
            import(str(vendor_cad_dir, "/screw_switch/Repeat_Screw_Switch.stl"));
}

module preview_led() {
    if (vendor_cad_dir == "")
        translate([0, 0, -8.6]) cylinder(d = led_diameter - 0.2, h = 8.6, $fn = 32);
    else
        translate([-1.47, 0, -9.6]) import(str(vendor_cad_dir, "/led_5mm/led-5mm.stl"));
}

module preview_leds() {
    translate([led_position.x, led_position.y, overall_height - 0.5]) preview_led();
    translate([led_position.x, led_position.y, 0.5]) mirror([0, 0, 1]) preview_led();
}

module preview_teeth() {
    for (a = tooth_angles)
        at_tooth(a) translate([0, 0, axle_z - tooth_thickness / 2]) tooth();
}

module csk_screw(d, length, head_d) {
    translate([0, 0, -(head_d - d) / 2]) cylinder(d1 = d, d2 = head_d, h = (head_d - d) / 2, $fn = 16);
    translate([0, 0, -length]) cylinder(d = d, h = length, $fn = 12);
}

module pan_screw(d, length, head_d, head_h) {
    cylinder(d = head_d, h = head_h, $fn = 16);
    translate([0, 0, -length]) cylinder(d = d, h = length + eps, $fn = 12);
}

module preview_screws() {
    for (a = tooth_angles, v = [-1, 1] * tooth_bolt_spacing / 2)
        at_tooth(a) translate([tooth_bolt_u, v, overall_height]) csk_screw(3, tooth_bolt_length, 6);
    for (p = lid_posts)
        translate([p.x, p.y, overall_height]) csk_screw(3, lid_screw_length, 6);
    for (a = [0, 180], angle = [0:90:270])
        rotate(a)
            translate([motor_face_x + motor_plate_thickness, motor_offset_y + motor_bolt_circle / 2 * cos(angle + motor_bolt_angle),
                       axle_z + motor_bolt_circle / 2 * sin(angle + motor_bolt_angle)])
                rotate([0, 90, 0]) pan_screw(2, motor_screw_length, 3.8, 1.3);
    for (side = [-1, 1])
        translate([imu_holes_center.x + side * imu_hole_pitch / 2, imu_holes_center.y,
                   body_height + imu_lid_recess - imu_post_height - imu_preview_size.z])
            mirror([0, 0, 1]) pan_screw(2, 4, 3.8, 1.3);
}

module preview_nuts() {
    for (a = tooth_angles, v = [-1, 1] * tooth_bolt_spacing / 2)
        at_tooth(a) translate([tooth_bolt_u, v, tooth_nut_trap_depth - 2.4]) cylinder(d = 5.5 / cos(30), h = 2.4, $fn = 6);
}

module preview_inserts() {
    for (p = lid_posts)
        translate([p.x, p.y, body_height - lid_insert_depth]) cylinder(d = lid_insert_diameter, h = lid_insert_depth, $fn = 16);
}

function path_length(p, i = 0) = i >= len(p) - 1 ? 0 : norm(p[i + 1] - p[i]) + path_length(p, i + 1);

// [name, gauge, conductors, path]
over_top_z = axle_z + motor_diameter / 2 + 1.6;
wire_runs = [
    ["iBUS receiver to ESP32", 28, 3, [[-23.5, receiver_y, 20], [-26, receiver_y, 20], [-26, -31.5, 6], [-22, -31.5, 4.5]]],
    ["ESC signal and BEC to ESP32", 28, 4, [[37, esc_position.y - 12.5, 7.5], [27, esc_position.y - 12.5, 7.5], [23, -31.5, 4.5]]],
    ["GY-521 to ESP32", 28, 4, [[-8, -19, 30], [-12, -26, 30.5], [-12, -31.5, 28]]],
    ["Heading LEDs to ESP32", 28, 2, [[-20, -31.5, 27.5], [-15, -26, over_top_z], [-15, 17, over_top_z], [-28, 17, 28],
                                     [-46, 19, 28], [-50.75, 23.67, 26], [-46, 19, 28], [-46, 19, 8], [-50.75, 23.67, 9]]],
    ["Motor B to ESC", 22, 2, [[22, -13.5, 17], [26, -13.5, 10], [28, -14, 6], [31, -16, 7.5]]],
    ["Motor A to ESC", 22, 2, [[-23, 13.5, 22], [-23, 13.5, over_top_z], [24, 13.5, over_top_z], [24, -1, over_top_z],
                              [28, -1, 20], [28, -6, 8], [31, -12, 7.5]]],
    ["Battery to XT30", 20, 2, [[-22.5, battery_y + 2, 12], [-26, 37, 8]]],
    ["XT30 to switch", 20, 1, [[-42, 36, 8], [-44, 30, 14], [-38, 28, 18]]],
    ["Switch and battery negative to ESC", 20, 2, [[-33, 22, 26], [-25, 20, over_top_z], [22, 20, over_top_z], [24, -1, over_top_z],
                                                    [28, -1, 20], [28, -6, 8], [33, -12, 7.5]]],
];

function wire_od(gauge) = gauge == 20 ? 1.8 : gauge == 22 ? 1.5 : 0.9;

module wire(points, d, n) {
    for (k = [0:n - 1])
        translate([1, 1, 0] * (k - (n - 1) / 2) * d * 0.75)
            for (i = [0:len(points) - 2])
                hull() {
                    translate(points[i]) sphere(d = d, $fn = 8);
                    translate(points[i + 1]) sphere(d = d, $fn = 8);
                }
}

module preview_wiring() {
    for (run = wire_runs) {
        echo(str("WIRE|", run[0], "|", run[1], "|", run[2], "|", path_length(run[3])));
        wire(run[3], wire_od(run[1]), run[2]);
    }
}

module preview_connectors() {
    preview_box(xt30_size, -34, 36, floor_thickness + 1);
}

module assembly() {
    preview_item("body", "#a3b6c3") body();
    preview_item("screws", "#c9ccd1") preview_screws();
    preview_item("inserts", "#c8a43c") preview_inserts();
    preview_item("nuts", "#c9ccd1") preview_nuts();
    preview_item("wiring", "#d9443a") preview_wiring();
    preview_item("connector", "#f2e9c9") preview_connectors();
    preview_item("tooth", "#3b3f45") preview_teeth();
    preview_item("motor", "#6f7c88") preview_motors();
    preview_item("wheel", "#285ed4") preview_wheels();
    preview_item("hub", "#9ca12e") preview_hubs();
    preview_item("battery", "#e08727") preview_battery();
    preview_item("esp32", "#2d946e") preview_esp32();
    preview_item("receiver", "#7d59b5") preview_receiver();
    preview_item("esc", "#bd4163") preview_esc();
    preview_item("led", "#f4cf39") preview_leds();
    translate([0, 0, preview_lid_lift]) {
        preview_item("lid", "#708c9a") lid();
        preview_item("imu", "#22a9c4") preview_imu();
        preview_item("switch", "#ae563d") preview_switch();
    }
}

if (part == "body") body();
if (part == "lid") translate([0, 0, overall_height]) rotate([180, 0, 0]) lid();
if (part == "tooth") tooth();
if (part == "tooth_dxf") translate([-tooth_tab_inner, 0]) tooth_profile();
if (part == "tooth_cover") tooth_cover();
if (part == "lock_box") translate([0, 0, box_lift + box_floor]) lock_box();
if (part == "lock_preview") lock_preview();
if (part == "assembly") assembly();
