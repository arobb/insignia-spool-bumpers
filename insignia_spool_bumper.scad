// Insignia cardboard spool edge bumper for Creality CFS.
// All dimensions are in millimeters. Check physical fit before using in the CFS.
// SPDX-License-Identifier: Apache-2.0 OR CERN-OHL-P-2.0

/* [Spool measurements] */
spool_diameter = 200.025;
cardboard_thickness = 3.0;

/* [Fit adjustments] */
// Extra room in the slot, measured across the cardboard thickness.
slot_clearance = 0.10;
// Extra room between the cardboard rim and the inside of the tread, per radius.
radial_clearance = 0.05;

/* [Bumper geometry] */
tread_thickness = 0.70;
lip_thickness = 0.40;
// Put the longer lip on the build plate.
bottom_lip_depth = 2.5;
// Keep the upper lip short to minimize unsupported overhang.
top_lip_depth = 1.5;

/* [Output] */
full_ring = true;
test_angle = 12;

/* [Hidden] */
model_version = "1.0.0";
rim_r = spool_diameter / 2 + radial_clearance;
outer_r = rim_r + tread_thickness;
slot = cardboard_thickness + slot_clearance;
height = slot + 2 * lip_thickness;
angle = full_ring ? 360 : test_angle;
$fn = 720;

assert(slot > 0 && rim_r > max(bottom_lip_depth, top_lip_depth));
assert(tread_thickness > 0 && lip_thickness > 0);
assert(test_angle > 0 && test_angle < 180);

echo(model_version = model_version, slot_width_mm = slot, bumper_od_mm = 2 * outer_r,
     bumper_axial_width_mm = height);

// Cross-section coordinates are [radius, height].
// The slot opens toward the spool center (smaller radius).
module bumper_profile() {
    polygon(points = [
        [rim_r - bottom_lip_depth, 0],
        [outer_r, 0],
        [outer_r, height],
        [rim_r - top_lip_depth, height],
        [rim_r - top_lip_depth, height - lip_thickness],
        [rim_r, height - lip_thickness],
        [rim_r, lip_thickness],
        [rim_r - bottom_lip_depth, lip_thickness]
    ]);
}

module bumper() {
    rotate_extrude(angle = angle, convexity = 10)
        bumper_profile();
}

// Move the small test segment close to the origin for easy slicing.
if (full_ring) {
    bumper();
} else {
    translate([-rim_r, 0, 0])
        rotate([0, 0, -test_angle / 2])
            bumper();
}
