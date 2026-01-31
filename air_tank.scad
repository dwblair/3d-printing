// Air Tank - Cylinder with rounded end caps
// Total length: 23 mm
// Diameter: 9.5 mm
// End cap length: ~4.8 mm (hemispherical)

// actual 'width' is 9.525
// so we need to 'shave' off .8
total_length = 23;
diameter = 10.3;
radius = diameter / 2;  // 4.75 mm

// The cylinder length is total minus two hemisphere heights
cylinder_length = total_length - (2 * radius);  // 13.5 mm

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

air_tank();
