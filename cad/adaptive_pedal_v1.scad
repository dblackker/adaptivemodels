/*
Adaptive Bike Pedal Attachment v1

Parametric OpenSCAD model for an adaptive child bike pedal attachment. The
design mounts to or straps around a standard child/BMX-style flat pedal and
adds shoe positioning features without permanently modifying the bike.

Design intent:
- Keep the foot better positioned on the pedal.
- Avoid a fully locked-in cage that prevents emergency release.
- Keep geometry simple enough for support-minimized FDM printing.
- Use parameters and comments so each design decision can be reviewed.

Prototype safety:
- Inspect before every ride.
- Test at walking speed before normal riding.
- Stop use if cracks, deformation, discomfort, numbness, or pressure marks appear.
- Consult a PT/OT or adaptive cycling specialist if possible.
*/

$fn = 56;

// -------------------------
// Child and shoe parameters
// -------------------------

// Outside length of the riding shoe. Kids size 13 is commonly near 190-205 mm; measure the actual shoe.
shoe_length_mm = 205;

// Widest outside width of the shoe at the forefoot.
shoe_width_mm = 80;

// Outside heel width of the shoe where the heel cup should guide the foot.
heel_width_mm = 55;

// Extra length and width allowance for growth, thicker shoes, and easy release.
growth_allowance_mm = 18;

// -------------------------
// Platform parameters
// -------------------------

// Total printed platform length. Keep longer than shoe_length_mm + growth allowance.
platform_length_mm = max(225, shoe_length_mm + growth_allowance_mm + 12);

// Base thickness under the shoe. Increase for stronger prototypes.
base_thickness_mm = 6;

// Radius used for rounded 2D outlines. True 3D fillets are limited in basic OpenSCAD.
fillet_radius_mm = 8;

// Diameter for drain and lightening holes through the platform.
drain_hole_diameter_mm = 9;

// Drain holes are optional. Disabled by default because early renders made the platform too perforated.
enable_drain_holes = false;

// -------------------------
// Heel cup and side support
// -------------------------

// Height of the rear heel cup. Gives material above the angled heel-lock strap slots.
heel_cup_height_mm = 46;

// Front-to-back heel cup depth.
heel_cup_depth_mm = 34;

// Height of the heel-cup side rails. V1 uses short heel rails, not full-length foot walls.
side_wall_height_mm = 20;

// Printed thickness of heel cup and heel-side support walls. Avoid going below 4 mm for FDM prototypes.
side_wall_thickness_mm = 5;

// Extra clearance between the shoe and guiding walls.
shoe_clearance_mm = 6;

// Total printed platform width. Keep wider than shoe width plus heel support clearance.
platform_width_mm = max(95, shoe_width_mm + growth_allowance_mm + 2 * side_wall_thickness_mm);

// Width of the rear platform/heel cup outside edge. Keep close to forefoot width to avoid an exaggerated taper.
heel_platform_width_mm = max(heel_width_mm + shoe_clearance_mm + growth_allowance_mm + 2 * side_wall_thickness_mm, platform_width_mm * 0.84);

// Mild toe-out correction angle. Positive value rotates the guide outward for the selected side.
toe_out_angle_degrees = 5;

// Select "left" or "right" for mirrored toe-out direction.
left_or_right = "left";

// Enable small forefoot guide blocks without closing the toe area.
// Disabled for the open sandal-style v1 shape.
enable_toe_guide_blocks = false;

// Forward extension of the heel cup side rails along both platform edges.
heel_cup_side_extension_mm = 58;

// Radius for the rounded front nose of each heel side rail in X/Z side profile.
heel_rail_front_round_radius_mm = 16;

// Number of hull segments used to approximate the rounded front nose.
heel_rail_front_round_segments = 14;

// Heel-lock strap slot angle in the vertical X/Z plane.
heel_lock_strap_angle_degrees = 30;

// Rotate the heel-cup slot shape in its wall plane. 90 degrees flips the slot orientation.
heel_lock_slot_rotation_degrees = 90;

// Optional platform strap slots. Disabled by default so the shoe platform stays clean.
enable_platform_strap_slots = false;

// Add a reinforced outside anchor boss for bolting one end of the heel strap.
enable_heel_strap_anchor = true;

// Side used for the bolted strap anchor. "outside" follows left_or_right; use "left" or "right" to force a model side.
heel_strap_anchor_side = "outside";

// Strap anchor boss dimensions. Use a broad boss and washer land instead of a thin tab.
heel_strap_anchor_length_mm = 24;
heel_strap_anchor_height_mm = 20;
heel_strap_anchor_wall_mm = 7;

// M5 strap anchor hardware clearance and washer support.
heel_strap_anchor_bolt_diameter_mm = 6;
heel_strap_anchor_washer_diameter_mm = 15;
heel_strap_anchor_washer_recess_depth_mm = 3.0;
heel_strap_anchor_pad_diameter_mm = max(heel_strap_anchor_washer_diameter_mm + 8, heel_strap_anchor_bolt_diameter_mm * 3);

// -------------------------
// Strap parameters
// -------------------------

// Hook-and-loop strap width. Common practical sizes are 20-25 mm.
strap_width_mm = 25;

// Number of strap stations. Two gives forefoot and midfoot retention.
strap_slot_count = 2;

// Length of each rounded base slot used to route hook-and-loop straps.
strap_slot_length_mm = strap_width_mm + 10;

// Extra clearance in strap slot height so straps slide without sharp compression.
strap_slot_clearance_mm = 3;

// -------------------------
// Pedal mounting parameters
// -------------------------

// Center-to-center spacing between mounting slot rows. Measure the actual pedal.
pedal_mount_hole_spacing_mm = 55;

// Length of each mounting slot to tolerate unknown child/BMX pedal geometry.
mount_slot_length_mm = 26;

// Clearance diameter for M5 hardware. Use around 5.5-6.0 mm for printed parts.
bolt_diameter_mm = 6;

// Recess diameter for low-profile M5 bolt heads or washers so hardware sits flush.
washer_recess_diameter_mm = 13;

// Recess depth for low-profile M5 bolt heads or washers. Keep enough base material below the pocket.
washer_recess_depth_mm = 2.8;

// Extra slot length for the recessed bolt-head/washer pocket around each mounting slot.
mount_recess_slot_length_mm = mount_slot_length_mm + 8;

// -------------------------
// Derived values
// -------------------------

side_sign = left_or_right == "right" ? -1 : 1;
guide_angle = side_sign * toe_out_angle_degrees;
inner_width_mm = shoe_width_mm + shoe_clearance_mm + growth_allowance_mm * 0.35;
heel_inner_width_mm = heel_width_mm + shoe_clearance_mm + growth_allowance_mm * 0.25;
side_wall_y_mm = inner_width_mm / 2 + side_wall_thickness_mm / 2;
strap_slot_height_mm = strap_width_mm + strap_slot_clearance_mm;
wall_slot_cut_height_mm = max(5, min(9, strap_slot_clearance_mm + 4));
strap_start_x_mm = -platform_length_mm / 2 + heel_cup_depth_mm + 46;
strap_spacing_mm = strap_slot_count > 1 ? min(74, shoe_length_mm * 0.36) / (strap_slot_count - 1) : 0;
guide_length_from_heel_mm = min(shoe_length_mm + growth_allowance_mm * 0.35, platform_length_mm - 38);
wall_corner_radius_mm = min(3, side_wall_thickness_mm / 2);
heel_outer_width_mm = heel_inner_width_mm + 2 * side_wall_thickness_mm;
heel_cup_outer_width_mm = max(heel_outer_width_mm, heel_platform_width_mm);
heel_outer_depth_mm = heel_cup_depth_mm + side_wall_thickness_mm;
heel_curve_segments = 28;
toe_curve_depth_mm = min(42, platform_length_mm * 0.20);
toe_curve_segments = 28;
heel_open_x_mm = -platform_length_mm / 2 + heel_outer_depth_mm;
toe_center_x_mm = platform_length_mm / 2 - toe_curve_depth_mm;
body_overlap_mm = 0.2;
heel_side_end_x_mm = min(heel_open_x_mm + heel_cup_side_extension_mm, toe_center_x_mm - 12);
heel_lock_slot_base_x_mm = heel_open_x_mm + heel_cup_side_extension_mm * 0.56;
heel_lock_slot_y_inset_mm = side_wall_thickness_mm / 2;
anchor_side_sign = heel_strap_anchor_side == "left" ? -1
    : heel_strap_anchor_side == "right" ? 1
    : left_or_right == "right" ? -1
    : 1;
heel_strap_anchor_x_mm = heel_open_x_mm + heel_cup_side_extension_mm * 0.18;
heel_strap_anchor_z_mm = base_thickness_mm + heel_cup_height_mm * 0.32;
heel_strap_anchor_y_mm = anchor_side_sign * (platform_edge_y_at_x(heel_strap_anchor_x_mm) + heel_strap_anchor_wall_mm / 2 - body_overlap_mm);

function platform_edge_y_at_x(x) =
    heel_platform_width_mm / 2
    + (platform_width_mm / 2 - heel_platform_width_mm / 2)
    * ((x - heel_open_x_mm) / max(1, toe_center_x_mm - heel_open_x_mm));

function heel_rail_front_end_x(z, rail_height) =
    let(
        r = min(heel_rail_front_round_radius_mm, rail_height / 2),
        zc = rail_height - r,
        dz = z - zc
    )
    z <= zc ? heel_side_end_x_mm
    : heel_side_end_x_mm - r + sqrt(max(0, r * r - dz * dz));

// -------------------------
// Helper modules
// -------------------------

// Rounded 2D rectangle using a hull of circles. This softens plan-view corners for child safety.
module rounded_rect_2d(length, width, radius) {
    safe_radius = min(radius, min(length, width) / 2 - 0.1);
    hull() {
        for (x = [-length / 2 + safe_radius, length / 2 - safe_radius])
            for (y = [-width / 2 + safe_radius, width / 2 - safe_radius])
                translate([x, y]) circle(r = safe_radius);
    }
}

module rounded_box(length, width, height, radius) {
    linear_extrude(height = height)
        rounded_rect_2d(length, width, radius);
}

// Rounded-ended slot used for straps and mounting holes to avoid sharp internal corners.
module rounded_slot_2d(length, diameter) {
    hull() {
        translate([-length / 2, 0]) circle(d = diameter);
        translate([ length / 2, 0]) circle(d = diameter);
    }
}

module rounded_slot_cut(length, diameter, height, centered = false) {
    linear_extrude(height = height, center = centered)
        rounded_slot_2d(length, diameter);
}

// Slot through a vertical side rail. The slot's long axis tilts in X/Z so a strap
// can rise over the top of the foot instead of lying flat in plan view.
module angled_wall_slot_cut(length, diameter, depth, z_angle_degrees) {
    rotate([90, 0, 0])
        linear_extrude(height = depth, center = true)
            rotate([0, 0, z_angle_degrees])
                rounded_slot_2d(length, diameter);
}

// Through-hole normal to a side wall or boss for an M5-style strap anchor bolt.
module side_bolt_hole_cut(diameter, depth) {
    rotate([90, 0, 0])
        cylinder(d = diameter, h = depth, center = true);
}

module side_cylinder(diameter, depth) {
    rotate([90, 0, 0])
        cylinder(d = diameter, h = depth, center = true);
}

// Curved sole-style platform: heel curve aligns to the heel cup and toe is rounded.
module sole_platform_2d() {
    heel_ry = heel_platform_width_mm / 2;
    toe_ry = platform_width_mm / 2;

    polygon(points = concat(
        // Rear heel curve, using the same curve depth as the heel cup.
        [for (a = [270 : -(180 / heel_curve_segments) : 90]) [heel_open_x_mm + heel_outer_depth_mm * cos(a), heel_ry * sin(a)]],

        // Upper transition into the wider forefoot and toe.
        [[toe_center_x_mm, toe_ry]],

        // Rounded toe end.
        [for (a = [90 : -(180 / toe_curve_segments) : -90]) [toe_center_x_mm + toe_curve_depth_mm * cos(a), toe_ry * sin(a)]],

        // Lower transition back to the curved heel.
        [[heel_open_x_mm, -heel_ry]]
    ));
}

// Semi-elliptical heel band. This creates a curved rear cup instead of a square box.
module curved_heel_band_2d() {
    outer_rx = heel_outer_depth_mm;
    outer_ry = heel_cup_outer_width_mm / 2;
    inner_rx = max(1, outer_rx - side_wall_thickness_mm);
    inner_ry = max(1, outer_ry - side_wall_thickness_mm);

    difference() {
        polygon(points = concat(
            [for (a = [90 : (180 / heel_curve_segments) : 270]) [outer_rx * cos(a), outer_ry * sin(a)]],
            [[0, -outer_ry], [0, outer_ry]]
        ));

        polygon(points = concat(
            [for (a = [90 : (180 / heel_curve_segments) : 270]) [inner_rx * cos(a), inner_ry * sin(a)]],
            [[0, -inner_ry], [0, inner_ry]]
        ));
    }
}

// -------------------------
// Geometry modules
// -------------------------

module main_platform() {
    linear_extrude(height = base_thickness_mm)
        sole_platform_2d();
}

module heel_side_rail_2d(side, end_x = heel_side_end_x_mm) {
    x0 = heel_open_x_mm - body_overlap_mm;
    x1 = end_x;
    outer_y0 = side * platform_edge_y_at_x(x0);
    outer_y1 = side * platform_edge_y_at_x(x1);
    inner_y0 = side * (platform_edge_y_at_x(x0) - side_wall_thickness_mm);
    inner_y1 = side * (platform_edge_y_at_x(x1) - side_wall_thickness_mm);

    polygon(points = side > 0
        ? [[x0, inner_y0], [x0, outer_y0], [x1, outer_y1], [x1, inner_y1]]
        : [[x0, outer_y0], [x0, inner_y0], [x1, inner_y1], [x1, outer_y1]]
    );
}

module heel_side_rails(rail_height) {
    // Both rails follow the platform edge. The front end has a vertical face down
    // to the platform, then a rounded top corner into the flat top.
    for (side = [-1, 1]) {
        for (i = [0 : heel_rail_front_round_segments - 1]) {
            z0 = rail_height * i / heel_rail_front_round_segments;
            z1 = rail_height * (i + 1) / heel_rail_front_round_segments;

            hull() {
                translate([0, 0, z0])
                    linear_extrude(height = 0.2)
                        heel_side_rail_2d(side, heel_rail_front_end_x(z0, rail_height));

                translate([0, 0, z1])
                    linear_extrude(height = 0.2)
                        heel_side_rail_2d(side, heel_rail_front_end_x(z1, rail_height));
            }
        }
    }
}

module heel_cup() {
    // Curved rear wall reduces heel slip without the square boxed-in feel.
    translate([heel_open_x_mm, 0, base_thickness_mm - body_overlap_mm])
        linear_extrude(height = heel_cup_height_mm + body_overlap_mm)
            curved_heel_band_2d();

    translate([0, 0, base_thickness_mm - body_overlap_mm])
        heel_side_rails(heel_cup_height_mm + body_overlap_mm);
}

module heel_strap_anchor_boss() {
    if (enable_heel_strap_anchor) {
        // Rectangular neck ties the anchor into the rail; round pad gives washer-bearing area.
        translate([
            heel_strap_anchor_x_mm,
            heel_strap_anchor_y_mm,
            heel_strap_anchor_z_mm - heel_strap_anchor_height_mm / 2
        ])
            rounded_box(
                heel_strap_anchor_length_mm,
                heel_strap_anchor_wall_mm,
                heel_strap_anchor_height_mm,
                wall_corner_radius_mm
            );

        translate([heel_strap_anchor_x_mm, heel_strap_anchor_y_mm, heel_strap_anchor_z_mm])
            side_cylinder(heel_strap_anchor_pad_diameter_mm, heel_strap_anchor_wall_mm);
    }
}

module toe_guide_blocks() {
    if (enable_toe_guide_blocks) {
        guide_x = -platform_length_mm / 2 + guide_length_from_heel_mm;
        for (y_pos = [-side_wall_y_mm, side_wall_y_mm]) {
            // Small toe guides provide a tactile boundary while keeping the toe area open.
            translate([guide_x, y_pos, base_thickness_mm])
                rounded_box(30, side_wall_thickness_mm, side_wall_height_mm + 4, wall_corner_radius_mm);
        }
    }
}

module shoe_retention_geometry() {
    // Keep the heel cup aligned with the platform heel curve. Toe-out correction
    // should apply to optional forefoot guides, not the rear cup/base interface.
    heel_cup();

    rotate([0, 0, guide_angle]) {
        toe_guide_blocks();
    }
}

module strap_slot_cutouts() {
    // Slots through the base let hook-and-loop straps wrap the shoe without requiring side walls.
    if (enable_platform_strap_slots) {
        for (i = [0 : strap_slot_count - 1]) {
            x_pos = strap_start_x_mm + i * strap_spacing_mm;
            for (y_pos = [-platform_width_mm * 0.28, platform_width_mm * 0.28]) {
                translate([x_pos, y_pos, -0.5])
                    rotate([0, 0, 90])
                        rounded_slot_cut(strap_slot_height_mm, wall_slot_cut_height_mm, base_thickness_mm + 1, false);
            }
        }
    }
}

module heel_lock_strap_slot_cutouts() {
    // Two heel-cup slots are rotated in the X/Z wall plane for the heel-lock strap path.
    for (side = [-1, 1]) {
        x_pos = heel_lock_slot_base_x_mm;
        y_pos = side * (platform_edge_y_at_x(x_pos) - heel_lock_slot_y_inset_mm);

        translate([x_pos, y_pos, base_thickness_mm + heel_cup_height_mm * 0.50])
            angled_wall_slot_cut(
                strap_width_mm + strap_slot_clearance_mm,
                wall_slot_cut_height_mm,
                side_wall_thickness_mm + 4,
                heel_lock_strap_angle_degrees + heel_lock_slot_rotation_degrees
            );
    }
}

module heel_strap_anchor_cutouts() {
    if (enable_heel_strap_anchor) {
        hole_depth = side_wall_thickness_mm + heel_strap_anchor_wall_mm + 4;
        washer_depth = heel_strap_anchor_washer_recess_depth_mm + 0.2;

        translate([heel_strap_anchor_x_mm, heel_strap_anchor_y_mm, heel_strap_anchor_z_mm])
            side_bolt_hole_cut(heel_strap_anchor_bolt_diameter_mm, hole_depth);

        // Shallow outside washer land so the bolt head or washer bears on a controlled surface.
        translate([
            heel_strap_anchor_x_mm,
            heel_strap_anchor_y_mm + anchor_side_sign * (heel_strap_anchor_wall_mm / 2 - heel_strap_anchor_washer_recess_depth_mm / 2),
            heel_strap_anchor_z_mm
        ])
            side_bolt_hole_cut(heel_strap_anchor_washer_diameter_mm, washer_depth);
    }
}

module pedal_mount_cutouts() {
    // Long slots support unknown pedal hole patterns and tolerance stack-up.
    for (y_pos = [-pedal_mount_hole_spacing_mm / 2, pedal_mount_hole_spacing_mm / 2]) {
        translate([0, y_pos, -0.5])
            rounded_slot_cut(mount_slot_length_mm, bolt_diameter_mm, base_thickness_mm + 1, false);
    }
}

module washer_recess_cutouts() {
    if (washer_recess_diameter_mm > bolt_diameter_mm && washer_recess_depth_mm > 0) {
        for (y_pos = [-pedal_mount_hole_spacing_mm / 2, pedal_mount_hole_spacing_mm / 2]) {
            translate([0, y_pos, base_thickness_mm - washer_recess_depth_mm])
                rounded_slot_cut(mount_recess_slot_length_mm, washer_recess_diameter_mm, washer_recess_depth_mm + 0.2, false);
        }
    }
}

module drain_and_lightening_cutouts() {
    // Keep holes away from mounting slots and the heel support area.
    if (enable_drain_holes) {
        for (x_pos = [-45, 45]) {
            if (abs(x_pos) < platform_length_mm / 2 - 28) {
                translate([x_pos, 0, -0.5])
                    cylinder(d = drain_hole_diameter_mm, h = base_thickness_mm + 1);
            }
        }
    }
}

module adaptive_pedal_attachment() {
    difference() {
        union() {
            main_platform();
            shoe_retention_geometry();
            heel_strap_anchor_boss();
        }

        pedal_mount_cutouts();
        washer_recess_cutouts();
        drain_and_lightening_cutouts();
        rotate([0, 0, guide_angle]) strap_slot_cutouts();
        heel_lock_strap_slot_cutouts();
        heel_strap_anchor_cutouts();
    }
}

adaptive_pedal_attachment();
