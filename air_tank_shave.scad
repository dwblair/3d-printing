// Air Tank with one side shaved flat
// Total length: 23 mm
// Diameter: 10.3 mm
// Shave: 0.8 mm off one side

total_length = 23;
diameter = 10.3;
radius = diameter / 2;  // 5.15 mm
shave_amount = 0.8;
cavity_width = 10;
cavity_length= 17;
cavity_depth = 5;
// Create the tank using hull of two spheres (capsule shape)
module air_tank() {
    hull() {
        // Bottom sphere
        translate([0, 0, radius])
            sphere(r = radius, $fn = 64);

        // Top sphere
        translate([0, 0, total_length - radius])
            sphere(r = radius, $fn = 64);
    }
}

// Shave off one side
difference() {
    air_tank();

    // Subtract a box from one side (Y+ side)
    // Position it so it cuts 0.8 mm into the tank
    translate([-radius, radius - shave_amount, -1])
        cube([diameter, shave_amount + 1, total_length + 2]);
    
    cube([cavity_width, cavity_depth,cavity_length]);
}
