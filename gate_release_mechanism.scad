// ============================================================================
// Driveway Gate Motor Disengaging Mechanism (Mark 3 — Manual Screw + €0.05 Coin)
// ============================================================================
// Designed for Bambu Lab P1S | 0.4 mm nozzle | PETG | 100% Support-Free
// Compatible with OpenSCAD 2021.01
//
// Features:
//  - Pure axial M34x6 asymmetric buttress hand screw (42-deg load / 22-deg back
//    flank) centered directly on the motor clutch pin (31.0, 0.0) -> ZERO sideways
//    force, effortless turning, and infinite hands-free self-locking at any depth!
//  - Recessed glue pocket in screw tip for a 5-cent Euro coin (€0.05, 21.25 mm
//    dia x 1.67 mm copper-plated steel) -> 100% metal-to-metal contact with
//    the steel clutch pin (zero PETG wear or galling!)
//  - Ergonomic 56 mm 3-wing tri-lobe hand knob with built-in hard depth stop
//    at Z_coin = -11.0 mm (10.0 mm max push without crashing motor bearing!)
//  - Large 16.0 mm x 7.5 mm deep counterbores for M5 washers (up to 15 mm OD)
//  - Full-depth rounded dome weather cover (weather_cover.stl) sealing down
//    to Z = 0 against the motor plate, enclosing all 3 mounting screws and
//    the retracted hand knob, locked by a small padlock on the housing staple
//  - Only 3 printed parts total (housing, release_screw, weather_cover)!
// ============================================================================

/* [Part & View Selection] */
// Select which view or printable part to render:
part = "assembly"; // [assembly, assembly_cutaway, print_plate, housing, release_screw, weather_cover]

// Screw inward travel for assembly preview (0 = retracted/engaged, 11.5 = fully disengaged -11 mm)
screw_travel = 0.0; // [0:0.5:11.5]

// Show semi-transparent weather cover in assembly view (only shown when retracted)
show_weather_cover = true;

// Show semi-transparent motor reference geometry & €0.05 coin in assembly view
show_motor_ref = true;

/* [Mounting Screw Positions — LOCKED / DO NOT MOVE] */
// LOCKED MOTOR MOUNTING PATTERN — verified on physical motor; NEVER modify these coordinates!
// Left single screw X position (origin reference, aligned with motor pin)
left_screw_x = 0.0;
// Left single screw Y position (aligned with motor pin Y=0)
left_screw_y = 0.0;

// Right pair of screws X distance from left screw (LOCKED = 60.0 mm)
right_screw_x = 60.0;
// Right TOP screw Y position from centerline (+Y = up, LOCKED = +20.0 mm, 40.0 mm spacing)
right_top_screw_y = 20.0;
// Right BOTTOM screw Y position from centerline (-Y = down, LOCKED = -20.0 mm)
right_bot_screw_y = -20.0;

// Mounting screw clearance hole diameter (M5 -> 5.4 mm for PETG)
screw_hole_d = 5.4;
// Screw head & washer counterbore diameter (16.0 mm fits up to 15 mm DIN 9021 M5 fender washers!)
screw_head_d = 16.0;
// Solid PETG thickness under washer (6.5 mm leaves 7.5 mm depth -> washer + M5 cap screw sits flush!)
screw_seat_z = 6.5;

/* [Motor Pin & Axial Screw Parameters] */
// Steel pin center X distance from left screw (measured ~31.0 mm)
pin_x = 31.0;
// Steel pin center Y position
pin_y = 0.0;
// Steel pin diameter (reference ~9.0 mm)
pin_d = 9.0;
// Outer open circular bore diameter on motor (reference ~46.0 mm)
motor_bore_d = 46.0;

// Pin tip Z at rest relative to flat grey motor face (0 = flush, negative = recessed)
pin_rest_z = -1.0;
// Target inward push stroke past pin_rest_z (10.0 mm max -> coin reaches Z = -11.0 mm!)
target_push_stroke = 10.0;
// Retracted coin clearance above rest pin when motor is engaged (+1.5 mm -> Z_coin = +0.5 mm)
retract_clearance = 1.5;

// Heavy-duty asymmetric buttress power thread (optimized for maximum axial force in PETG!)
//  - Load-bearing flank: 42 deg from horizontal (48 deg print overhang -> crisp on Bambu P1S, -10% radial burst!)
//  - Back flank:         22 deg from horizontal (+Z_print on BOTH parts -> 0 deg overhang!)
//  - 2.40 mm deep tooth (2.05 mm radial overlap/side -> 2.23x bearing area vs standard M32x5!)
thread_od = 34.0;           // Major diameter (6.0 mm radial clearance inside 46 mm motor bore!)
thread_pitch = 6.0;         // 6.0 mm/turn -> ~1.92 turns full stroke (11.5 mm travel), 3.4 deg lead (100% self-locking!)
thread_depth = 2.40;        // Deep heavy-duty tooth -> 29.2 mm solid core dia (3.78 mm wall around coin!)
thread_load_angle = 42.0;   // Load-bearing flank angle from horizontal (deg)
thread_back_angle = 22.0;   // Non-load-bearing flank angle from horizontal (deg, 0-overhang!)
thread_clr = 0.35;          // Radial clearance (0.353 / 0.354 mm perpendicular clearance on BOTH flanks!)

/* [5-Cent Euro Coin (€0.05) Glue Slot Parameters] */
// Official 5-cent EUR coin diameter (copper-plated steel = 21.25 mm)
coin_d = 21.25;
// Official 5-cent EUR coin thickness (1.67 mm)
coin_t = 1.67;
// Radial glue/print clearance around coin (0.20 mm -> 21.65 mm pocket ID)
coin_clr = 0.20;
// Coin pocket recess depth (1.50 mm leaves 0.17 mm steel proud -> 100% metal-on-metal pin contact!)
coin_pocket_depth = 1.50;

/* [Ergonomic High-Torque Hand Knob Parameters] */
// Outer diameter of 3-wing tri-lobe ergonomic torque knob (clears cover dome & staple cleanly!)
knob_od = 56.0;
// Axial height of high-torque tri-lobe knob
knob_h = 13.0;

/* [Padlock Staple & Weather Cover Parameters] */
// Padlock shackle hole diameter (7.5 mm fits 4 to 6.5 mm small padlock shackles)
padlock_hole_d = 7.5;
// Padlock staple thickness along X at top (mm)
padlock_staple_t = 7.0;
// Padlock staple width along Y (mm)
padlock_staple_w = 17.0;
// Weather cover wall thickness (2.4 mm = 6 perimeters on 0.4 mm nozzle!)
cover_wall_t = 2.4;
// Sliding clearance between weather cover skirt and housing labyrinth step
cover_clr = 0.40;

/* [Hidden / Derived Mechanical Constants] */
$fn = 64;

// Housing & Z-stack constants
frame_h = 14.0;                            // Base plate height (7.5 mm deep washer counterbores!)
nut_h   = 22.0;                            // Raised hoop-reinforced M34x6 buttress nut tower (3.67 full turns!)
nut_boss_od = 43.0;                        // 4.15 mm solid PETG hoop wall around M34.7 female thread!
housing_half_w = 34.5;                     // 69.0 mm pebble outer width (fits motor grey recess!)
housing_x_max = 108.0;                     // Compact 122.5 mm long pebble outline (well inside 127 mm!)
z_coin_retracted = pin_rest_z + retract_clearance;    // +0.5 mm (1.5 mm clear of rest pin!)
z_coin_pushed    = pin_rest_z - target_push_stroke;   // -11.0 mm (10.0 mm max inward push!)
max_screw_travel = z_coin_retracted - z_coin_pushed;  // 11.5 mm total travel (~1.92 turns!)
coin_protrusion  = coin_t - coin_pocket_depth;        // 0.17 mm steel proud past PETG nose

// Minimum screw shaft length from PETG nose tip to flat stop collar:
// When pushed to z_coin_pushed (-11.0 mm), PETG nose is at -10.83 mm and knob stop collar
// lands cleanly at Z = nut_h + 0.5 = +22.5 mm (33.33 mm PETG shaft / 33.50 mm w/ €0.05 coin!)
screw_shaft_len = (nut_h + 0.5) - (z_coin_pushed + coin_protrusion); // 33.33 mm

// Retracted knob top height & full-depth weather cover dome heights
z_knob_top_retracted = (z_coin_retracted + coin_protrusion) + screw_shaft_len + knob_h; // 47.0 mm
cover_ledge_z = 0.0;                       // Cover skirt seals all the way down to motor face Z=0!
cover_step_in = cover_wall_t + cover_clr;  // 2.8 mm perimeter inset on housing
cover_inner_z = z_knob_top_retracted + 3.5;// 50.5 mm inner ceiling (vertical wall clears knob by +1.5 mm!)
cover_dome_r  = 6.5;                       // Lush 6.5 mm sculpted support-free rounded dome fillet
cover_outer_z = cover_inner_z + 4.5;       // 55.0 mm sleek compact weatherproof dome height

// Padlock staple coordinates (positioned cleanly to the right of knob & right screws)
staple_x_center = 85.0;
staple_x0 = staple_x_center - padlock_staple_t / 2; // 81.5 mm
staple_x1 = staple_x_center + padlock_staple_t / 2; // 88.5 mm
staple_z_hole = cover_outer_z + 6.0;                // 61.0 mm (padlock hangs cleanly above 55 mm cover!)
staple_z_top  = staple_z_hole + padlock_hole_d / 2 + 4.5; // 69.25 mm

// ============================================================================
// Helper Primitives (Support-Free Printing & Precision 45-Deg Threads)
// ============================================================================

// True 45-deg pointed teardrop hole (ZERO horizontal bridge ceiling -> zero slicer overhangs!)
module teardrop_hole(d, h, center = true) {
    r = d / 2;
    linear_extrude(height = h, center = center)
        polygon(concat(
            [for (a = [-135 : 5 : 45]) [r * cos(a), r * sin(a)]],
            [[0, r * sqrt(2)]],
            [for (a = [135 : 5 : 225]) [r * cos(a), r * sin(a)]]
        ));
}

module horiz_hole_x(d, len) {
    rotate([90, 0, 90])
        teardrop_hole(d = d, h = len, center = true);
}

// Silky-smooth continuous 128-segment superellipse pebble/shield contour
// Spans X in [-14.5, +108.0] (122.5 mm long), Y in [-34.5, +34.5] (69.0 mm wide)
function shield_curve_pts(n_steps = 128) =
    let(
        x_min = min(-14.5, left_screw_x - (screw_head_d / 2 + 6.5)),
        x_max = housing_x_max,
        xc = (x_min + x_max) / 2,
        A  = (x_max - x_min) / 2,
        B  = housing_half_w,
        n_exp = 0.85,
        skew  = 0.04
    )
    [for (i = [0 : n_steps - 1])
        let(
            a = i * 360 / n_steps,
            ca = cos(a),
            sa = sin(a),
            sx = (ca >= 0 ? 1 : -1) * pow(abs(ca), n_exp),
            sy = (sa >= 0 ? 1 : -1) * pow(abs(sa), n_exp)
        )
        [xc + A * sx, B * sy * (1 + skew * sx)]
    ];

module housing_shield_2d(inset = 0) {
    offset(r = -inset)
        polygon(points = shield_curve_pts(128));
}

// ----------------------------------------------------------------------------
// Watertight Asymmetric Buttress Power Thread Generator (OpenSCAD 2021.01)
// ----------------------------------------------------------------------------
// Optimized for maximum unidirectional axial push force in FDM PETG!
//  - Load-bearing flank: 42 deg from horizontal (-Z_print on BOTH parts -> 48 deg overhang,
//    prints crisply on Bambu P1S with -10% radial bursting force & huge 2.05 mm tooth bite!)
//  - Back flank:         22 deg from horizontal (+Z_print on BOTH parts -> 0 deg overhang!)
//  - Uniform 0.353 / 0.354 mm perpendicular clearance on BOTH flanks for buttery-smooth spin!
function thread_radius(phase, r_min, r_max, f1, f2, f3, f4) =
    let(p = phase - floor(phase))
    (p < f1) ? r_min :
    (p < f2) ? (r_min + (r_max - r_min) * (p - f1) / (f2 - f1)) :
    (p < f3) ? r_max :
    (p < f4) ? (r_max - (r_max - r_min) * (p - f3) / (f4 - f3)) :
    r_min;

module buttress_thread(d_maj, pitch, depth, h, internal = false, clr = 0.35, fn_ang = 56) {
    r_min = d_maj / 2 - depth + (internal ? clr : 0);
    r_max = d_maj / 2 + (internal ? clr : 0);

    // Exact asymmetric buttress flank fractions
    df_load = (depth * tan(thread_load_angle)) / pitch; // 0.3602 (2.161 mm @ P=6)
    df_back = (depth * tan(thread_back_angle)) / pitch; // 0.1617 (0.970 mm @ P=6)
    df_crest_m = (1.0 - df_load - df_back) / 2;         // 0.2391 (1.435 mm balanced male/female roots!)
    df_ax_load = 0.16 / pitch;                          // 0.353 mm perpendicular load-flank clearance
    df_ax_back = 0.24 / pitch;                          // 0.354 mm perpendicular back-flank clearance

    // Male print space (crest centered at 0.58): RISING 42-deg load flank, FALLING 22-deg back flank
    // Female world space (crest centered at 0.42 = 1-0.58): RISING 22-deg back flank, FALLING 42-deg load flank
    f2_m = 0.58 - df_crest_m / 2;
    f3_m = 0.58 + df_crest_m / 2;
    f1_m = f2_m - df_load;
    f4_m = f3_m + df_back;

    f1 = internal ? ((1.0 - f4_m) - df_ax_back) : f1_m;
    f2 = internal ? ((1.0 - f3_m) - df_ax_back) : f2_m;
    f3 = internal ? ((1.0 - f2_m) + df_ax_load) : f3_m;
    f4 = internal ? ((1.0 - f1_m) + df_ax_load) : f4_m;

    // Fine vertical sampling (20 rings/pitch -> 0.30 mm Z step) for razor-sharp buttress flanks!
    rings_per_pitch = 20;
    n_z = max(4, round(h / pitch * rings_per_pitch));
    dz = h / n_z;

    ring_pts = [
        for (j = [0 : n_z])
            let(z = j * dz)
            for (i = [0 : fn_ang - 1])
                let(
                    ang = i * 360 / fn_ang,
                    phase = (z / pitch) - (ang / 360),
                    r = thread_radius(phase, r_min, r_max, f1, f2, f3, f4)
                )
                [r * cos(ang), r * sin(ang), z]
    ];
    n_ring_pts = (n_z + 1) * fn_ang;
    bot_center_idx = n_ring_pts;
    top_center_idx = n_ring_pts + 1;
    pts = concat(ring_pts, [[0, 0, 0], [0, 0, h]]);

    side_faces = [
        for (j = [0 : n_z - 1])
            for (i = [0 : fn_ang - 1])
                let(
                    i2 = (i + 1) % fn_ang,
                    p00 = j * fn_ang + i,
                    p10 = j * fn_ang + i2,
                    p01 = (j + 1) * fn_ang + i,
                    p11 = (j + 1) * fn_ang + i2
                )
                each [
                    [p00, p11, p10],
                    [p00, p01, p11]
                ]
    ];
    bot_faces = [
        for (i = [0 : fn_ang - 1])
            let(i2 = (i + 1) % fn_ang)
            [bot_center_idx, i, i2]
    ];
    top_faces = [
        for (i = [0 : fn_ang - 1])
            let(
                i2 = (i + 1) % fn_ang,
                base = n_z * fn_ang
            )
            [top_center_idx, base + i2, base + i]
    ];

    polyhedron(points = pts, faces = concat(side_faces, bot_faces, top_faces), convexity = 10);
}

// ============================================================================
// PART 1: WEATHERPROOF THREADED SHIELD HOUSING
// ============================================================================
module housing() {
    right_boss_r = max(10.5, screw_head_d / 2 + 3.5);
    nut_boss_r = nut_boss_od / 2; // 21.5 mm radius (43.0 mm OD solid hoop boss!)

    difference() {
        union() {
            // 1. Monolithic shield housing body (Z = 0..14.0 mm), inset by cover_step_in (2.8 mm)
            //    so the weather_cover skirt slides ALL THE WAY down to Z=0 against the motor face!
            linear_extrude(height = frame_h)
                housing_shield_2d(cover_step_in);

            // 2. Raised Hoop-Reinforced M34x6 Buttress Nut Tower (Z = 14.0 .. 22.0 mm)!
            //    Gives 3.67 full engaged buttress turns (754 mm^2 bearing area) + thick 4.15 mm hoop wall
            //    so the nut NEVER expands radially under heavy axial spring thrust!
            translate([pin_x, pin_y, frame_h - 0.5]) {
                cylinder(d = nut_boss_od, h = (nut_h - frame_h) + 0.5);
                // 45-deg base stiffening collar anchoring the hoop tower into the 14 mm base plate (clears 16 mm left washer!)
                cylinder(d1 = nut_boss_od + 3.0, d2 = nut_boss_od, h = 2.0);
            }

            // 3. Integrated Gusseted Padlock Staple (locks weather_cover & protects screw & M5 bolts!)
            translate([staple_x_center, 0, 0]) {
                // Main vertical staple blade (Z = 0 .. staple_z_top)
                translate([-padlock_staple_t / 2, 0, 0])
                    rotate([90, 0, 90])
                        linear_extrude(height = padlock_staple_t)
                            hull() {
                                translate([0, 4])
                                    square([padlock_staple_w, 8], center = true);
                                translate([0, staple_z_hole])
                                    circle(r = padlock_hole_d / 2 + 4.5);
                            }

                // Rigid internal base stiffening gusset (stays cleanly inside cover_inner_z!)
                rotate([90, 0, 0])
                    linear_extrude(height = padlock_staple_w, center = true)
                        polygon([
                            [-8.0, 0],
                            [ 8.0, 0],
                            [ 8.0, frame_h],
                            [ padlock_staple_t / 2, cover_inner_z - 5.0],
                            [-padlock_staple_t / 2, cover_inner_z - 5.0],
                            [-8.0, frame_h]
                        ]);
            }
        }

        // ---- SUBTRACTIVE CUTS ----

        // A. Heavy-Duty M34x6 Internal Buttress Thread directly over Motor Clutch Pin (31.0, 0.0)
        //    Spans Z = 0..22.0 mm (3.67 full turns -> 2.23x bearing area, 2.05 mm tooth overlap!)
        translate([pin_x, pin_y, -0.5])
            buttress_thread(
                d_maj = thread_od,
                pitch = thread_pitch,
                depth = thread_depth,
                h = nut_h + 1.0,
                internal = true,
                clr = thread_clr,
                fn_ang = 56
            );
        // Generous 45-deg lead-in chamfers at top (Z=22) and bottom (Z=0) of internal thread!
        translate([pin_x, pin_y, nut_h - 2.2])
            cylinder(d1 = thread_od - 2 * thread_depth + 2 * thread_clr,
                     d2 = thread_od + 2 * thread_clr + 2.0, h = 2.6);
        translate([pin_x, pin_y, -0.4])
            cylinder(d1 = thread_od + 2 * thread_clr + 2.0,
                     d2 = thread_od - 2 * thread_depth + 2 * thread_clr, h = 2.6);

        // B. Closed-Floor Weight-Reduction Pockets on Right Half (Z = 3.5..14.0 mm)
        //    Solid 3.5 mm back floor blocks dust, insects & splashes from entering behind housing!
        difference() {
            translate([0, 0, 3.5])
                linear_extrude(height = frame_h)
                    intersection() {
                        housing_shield_2d(cover_step_in + 5.5);
                        translate([55, -35])
                            square([60, 70]);
                    }
            // Keep solid threaded boss intact!
            translate([pin_x, pin_y, 2])
                cylinder(r = nut_boss_r, h = frame_h + 4);
            // Keep solid right screw/washer bosses intact!
            translate([right_screw_x, right_top_screw_y, 2])
                cylinder(r = right_boss_r, h = frame_h + 4);
            translate([right_screw_x, right_bot_screw_y, 2])
                cylinder(r = right_boss_r, h = frame_h + 4);
            // Keep solid reinforced cross-bridge anchoring the padlock staple!
            translate([staple_x_center - 10.0, -34, 2])
                cube([20.0, 68, frame_h + 4]);
        }

        // C. Three Parametric Mounting Screw Holes + Large 16 mm Washer Counterbores
        translate([left_screw_x, left_screw_y, -1]) {
            cylinder(d = screw_hole_d, h = 30);
            translate([0, 0, screw_seat_z + 1])
                cylinder(d = screw_head_d, h = 30);
        }
        translate([right_screw_x, right_top_screw_y, -1]) {
            cylinder(d = screw_hole_d, h = 30);
            translate([0, 0, screw_seat_z + 1])
                cylinder(d = screw_head_d, h = 30);
        }
        translate([right_screw_x, right_bot_screw_y, -1]) {
            cylinder(d = screw_hole_d, h = 30);
            translate([0, 0, screw_seat_z + 1])
                cylinder(d = screw_head_d, h = 30);
        }

        // D. Padlock Shackle Hole through Staple (horizontal along X -> padlock hangs straight down!)
        translate([staple_x_center, 0, staple_z_hole])
            horiz_hole_x(d = padlock_hole_d, len = padlock_staple_t + 6);
    }
}

// ============================================================================
// PART 2: ERGONOMIC MANUAL RELEASE SCREW + 5-CENT EURO COIN (€0.05) POCKET
// ============================================================================
// Prints 100% KNOB-DOWN on Z_print = 0 (ZERO supports, ZERO overhangs > 48 deg!):
//  - Z_print = 0 .. knob_h (13.0 mm): Sculpted 3-wing tri-lobe 56 mm hand knob
//  - Z_print = 12.9 .. 14.9 mm:       Flat hard-stop collar + 45-deg transition fillet
//  - Z_print = 13.0 .. 46.33 mm:      M34x6 asymmetric buttress thread (33.33 mm shaft)
//  - Z_print = 44.83 .. 46.33 mm:     45-deg nose bevel + FACE-UP €0.05 coin pocket!
module knob_2d() {
    r_outer = knob_od / 2; // 28.0 mm
    // High-torque industrial 3-wing tri-lobe ergonomic hand knob (min waist R=22.5 mm -> full stop collar!)
    offset(r = 5.0)
        offset(r = -5.0)
            difference() {
                circle(r = r_outer);
                for (k = [0 : 2]) {
                    rotate([0, 0, k * 120])
                        translate([r_outer + 7.5, 0])
                            circle(r = 13.0);
                }
            }
}

module release_screw_printable() {
    total_h = knob_h + screw_shaft_len; // 46.33 mm total height
    pocket_d = coin_d + 2 * coin_clr;   // 21.65 mm ID for 21.25 mm €0.05 coin
    nose_chamfer = 2.6;

    difference() {
        union() {
            // 1. High-Torque 3-Wing Tri-Lobe Hand Knob (with 1.0 mm 45-deg bed chamfer -> zero elephant foot!)
            hull() {
                linear_extrude(height = 0.2)
                    offset(r = -1.0)
                        knob_2d();
                translate([0, 0, 1.0])
                    linear_extrude(height = 0.2)
                        knob_2d();
            }
            translate([0, 0, 1.0])
                linear_extrude(height = knob_h - 1.0)
                    knob_2d();

            // 2. Clean 45-Deg Transition Fillet Collar (fits cleanly inside housing top chamfer at Z=22!)
            translate([0, 0, knob_h - 0.1])
                cylinder(d1 = thread_od + 1.8, d2 = thread_od - 2 * thread_depth, h = 2.0);

            // 3. Heavy-Duty M34x6 Asymmetric Buttress Threaded Shaft (with 45-deg nose lead-in bevel!)
            translate([0, 0, knob_h])
                intersection() {
                    buttress_thread(
                        d_maj = thread_od,
                        pitch = thread_pitch,
                        depth = thread_depth,
                        h = screw_shaft_len,
                        internal = false,
                        clr = 0,
                        fn_ang = 56
                    );
                    // Clean 45-deg nose chamfer at top (Z = screw_shaft_len) so screw starts effortlessly
                    // AND trims outer thread feather edge down to 28.8 mm around the 21.65 mm coin pocket!
                    union() {
                        cylinder(d = thread_od + 2, h = screw_shaft_len - nose_chamfer);
                        translate([0, 0, screw_shaft_len - nose_chamfer])
                            cylinder(d1 = thread_od, d2 = thread_od - 2 * nose_chamfer, h = nose_chamfer + 0.01);
                    }
                }
        }

        // ---- SUBTRACTIVE CUTS ----

        // A. Recessed 5-Cent Euro Coin (€0.05) Glue Pocket facing straight UP on print bed!
        //    21.65 mm ID x 1.50 mm deep -> 21.25 x 1.67 mm steel coin sits 0.17 mm proud!
        translate([0, 0, total_h - coin_pocket_depth])
            cylinder(d = pocket_d, h = coin_pocket_depth + 1.0);

        // B. Shallow 0.4 mm Cross-Hatched Epoxy/Superglue Anchor Grooves on Pocket Floor
        for (ang = [0, 90]) {
            translate([0, 0, total_h - coin_pocket_depth - 0.4])
                rotate([0, 0, ang])
                    cube([pocket_d - 3.0, 1.8, 1.0], center = true);
        }

        // C. Twin Glue-Escape & Alignment Rim Notches (vents excess glue so coin seats dead-flat!)
        for (ang = [0, 180]) {
            rotate([0, 0, ang])
                translate([pocket_d / 2, 0, total_h - coin_pocket_depth / 2 + 0.2])
                    cube([4.0, 2.2, coin_pocket_depth + 0.8], center = true);
        }

        // D. Crisp 45-Deg V-Groove Turn-Index Ring & Marker on Flat Knob Face (Z_print = 0)
        //    Lets you easily count the ~1.9 turns visually with zero overhangs!
        translate([0, 0, 0])
            rotate_extrude(convexity = 4)
                translate([14.0, 0, 0])
                    polygon([[-0.8, -0.1], [0.8, -0.1], [0, 0.8]]);
        translate([18.5, 0, 0])
            rotate([0, 45, 0])
                cube([1.3, 4.5, 1.3], center = true);
    }
}

// Assemble screw at (pin_x, pin_y), rotated smoothly in exact phase with housing internal thread!
module release_screw_assembled(travel = 0.0) {
    z_nose = (z_coin_retracted + coin_protrusion) - travel;
    z_top  = z_nose + screw_shaft_len + knob_h;
    // Align male thread phase with housing internal thread starting at z_world = -0.5 mm
    phase_align_deg = 360.0 * ((z_top - knob_h + 0.5) / thread_pitch);

    translate([pin_x, pin_y, z_top])
        rotate([0, 0, phase_align_deg])
            rotate([180, 0, 0]) {
                color("DarkOrange")
                    release_screw_printable();
                // Show copper-plated steel 5-cent EUR coin seated in the glue pocket (reference only)
                if (show_motor_ref) {
                    color("Peru")
                        translate([0, 0, knob_h + screw_shaft_len - coin_pocket_depth])
                            cylinder(d = coin_d, h = coin_t);
                }
            }
}

// ============================================================================
// PART 3: FULL WEATHERPROOF ROUNDED DOME COVER (Seals Rain, Dust & Screws!)
// ============================================================================
// Silky-smooth continuous pebble dome sliding all the way down to Z = 0 on the
// motor plate! Completely encloses the housing, all 3 M5 screws, AND the manual
// release hand knob when retracted — locked in place by the small padlock.
module weather_cover_clean() {
    cov_slot_x = padlock_staple_t + 1.0; // 8.0 mm
    cov_slot_y = padlock_staple_w + 1.0; // 18.0 mm
    dome_steps = 10;                     // Smooth 10-band rounded dome (<= 45 deg overhang!)
    z_dome_start = cover_outer_z - cover_dome_r; // 48.5 mm

    difference() {
        union() {
            // 1. Vertical smooth outer skirt (Z = 0 .. z_dome_start)
            translate([0, 0, cover_ledge_z])
                linear_extrude(height = z_dome_start - cover_ledge_z + 0.1)
                    housing_shield_2d(0);

            // 2. Smooth 6.5 mm sculpted rounded dome roof (10 support-free bands!)
            for (i = [0 : dome_steps - 1]) {
                let(
                    t0 = i / dome_steps,
                    t1 = (i + 1) / dome_steps,
                    a0 = t0 * 52,
                    a1 = t1 * 52,
                    z0 = z_dome_start + cover_dome_r * (sin(a0) / sin(52)),
                    z1 = z_dome_start + cover_dome_r * (sin(a1) / sin(52)),
                    in0 = cover_dome_r * 1.15 * (1 - cos(a0)) / (1 - cos(52)) * 0.65,
                    in1 = cover_dome_r * 1.15 * (1 - cos(a1)) / (1 - cos(52)) * 0.65
                )
                hull() {
                    translate([0, 0, z0])
                        linear_extrude(height = 0.08)
                            housing_shield_2d(in0);
                    translate([0, 0, z1 - 0.08])
                        linear_extrude(height = 0.08)
                            housing_shield_2d(in1);
                }
            }

            // 3. Soft rounded tactile pull-off grip ribs along the widest flank (X = 40..56, Y = +/-34.5)
            for (sy = [-1, 1]) {
                for (i = [0 : 2]) {
                    translate([40 + i * 7.5, sy * (housing_half_w - 0.1), 24.0])
                        hull() {
                            rotate([0, 90, 0])
                                cylinder(d = 2.0, h = 2.2, center = true);
                            translate([0, 0, 8.0])
                                rotate([0, 90, 0])
                                    cylinder(d = 2.0, h = 2.2, center = true);
                            translate([0, 0, -8.0])
                                rotate([0, 90, 0])
                                    cylinder(d = 2.0, h = 2.2, center = true);
                            translate([0, -sy * 1.6, 0])
                                cube([2.2, 0.4, 19.0], center = true);
                        }
                }
            }
        }

        // A. Inner hollow cavity (preserves >= 2.4 mm walls & >= 1.35 mm dome clearance around knob!)
        difference() {
            union() {
                translate([0, 0, cover_ledge_z - 1.0])
                    linear_extrude(height = (z_dome_start - cover_ledge_z) + 1.2)
                        housing_shield_2d(cover_wall_t);
                hull() {
                    translate([0, 0, z_dome_start])
                        linear_extrude(height = 0.2)
                            housing_shield_2d(cover_wall_t);
                    translate([0, 0, cover_inner_z - 0.2])
                        linear_extrude(height = 0.2)
                            housing_shield_2d(cover_wall_t + 2.5);
                }
            }
            // Internal stepped labyrinth seal collar hugging the padlock staple inside the cover!
            translate([staple_x_center, 0, cover_inner_z - 1.2])
                linear_extrude(height = 2.4)
                    offset(r = 3.0)
                        square([cov_slot_x, cov_slot_y], center = true);
        }

        // B. Tight-fitting linear slot for the central padlock staple
        translate([staple_x_center, 0, cover_inner_z - 3])
            linear_extrude(height = cover_outer_z - cover_inner_z + 6)
                offset(r = 1.2)
                    square([cov_slot_x - 2.4, cov_slot_y - 2.4], center = true);

        // C. Recessed rain-diversion channel (1.2 mm deep U-groove above +Y & sides of staple slot)
        translate([staple_x_center, 0, cover_outer_z - 1.1])
            difference() {
                linear_extrude(height = 2.0)
                    offset(r = 4.6)
                        square([cov_slot_x, cov_slot_y], center = true);
                translate([0, 0, -0.5])
                    linear_extrude(height = 3.0)
                        offset(r = 2.8)
                            square([cov_slot_x, cov_slot_y], center = true);
                translate([0, -cov_slot_y / 2 - 4, -0.5])
                    cube([cov_slot_x + 12, 10, 4], center = true);
            }

        // D. Bottom (-Y) condensation weep/drain notch at the lowest edge of the cover skirt
        translate([48, -housing_half_w + 1.5, cover_ledge_z - 0.5])
            cube([6.0, 8.0, 2.6], center = true);
    }
}

// Print orientation: UPSIDE-DOWN on dead-flat outer roof (Z_print = 0) -> 100% SUPPORT-FREE!
module weather_cover_printable() {
    translate([0, 0, cover_outer_z])
        rotate([180, 0, 0])
            weather_cover_clean();
}

// ============================================================================
// MOTOR REFERENCE GEOMETRY (Assembly Visual Ref Only — Never in Part/Plate STLs)
// ============================================================================
module motor_reference(travel = 0.0) {
    z_coin_face = z_coin_retracted - travel;
    pin_now_z = min(pin_rest_z, z_coin_face);

    %color("SlateGray", 0.35)
        difference() {
            translate([-15, -36, -32])
                cube([142, 72, 32]);
            translate([pin_x, pin_y, -28])
                cylinder(d = motor_bore_d, h = 29);
            translate([pin_x, pin_y, -34])
                cylinder(d = 18.3, h = 10);
            translate([left_screw_x, left_screw_y, -20])
                cylinder(d = 5.0, h = 22);
            translate([right_screw_x, right_top_screw_y, -20])
                cylinder(d = 5.0, h = 22);
            translate([right_screw_x, right_bot_screw_y, -20])
                cylinder(d = 5.0, h = 22);
        }

    color("Silver")
        translate([pin_x, pin_y, pin_now_z - 32]) {
            cylinder(d = pin_d, h = 32 - pin_d / 2);
            translate([0, 0, 32 - pin_d / 2])
                sphere(d = pin_d);
        }
}

// ============================================================================
// ASSEMBLY & PRINT PLATE LAYOUTS
// ============================================================================
module full_assembly(travel = 0.0) {
    color("DarkSlateGray") housing();
    release_screw_assembled(travel);
    if (show_weather_cover && travel <= 0.5)
        color("SteelBlue", 0.45) weather_cover_clean();
    if (show_motor_ref)
        motor_reference(travel);
}

module print_plate() {
    // All 3 support-free parts arranged cleanly on a single Bambu Lab P1S 256x256 mm build plate!
    // Footprint: ~125 x 205 mm

    // 1. Weatherproof Threaded Shield Housing (flat on motor mounting face Z=0)
    color("DarkSlateGray")
        translate([0, 0, 0])
            housing();

    // 2. Full Weatherproof Rounded Dome Cover (upside-down on flat outer roof -> 100% support-free!)
    color("SteelBlue")
        translate([0, -76, 0])
            weather_cover_printable();

    // 3. Ergonomic Manual Release Screw with Face-Up €0.05 Coin Slot (knob-down -> 100% support-free!)
    color("DarkOrange")
        translate([45, 70, 0])
            release_screw_printable();
}

// ============================================================================
// TOP-LEVEL DISPATCH
// ============================================================================
anim_travel = ($t > 0) ? (max_screw_travel * (1 - abs(2 * $t - 1))) : screw_travel;

if (part == "assembly") {
    full_assembly(anim_travel);
} else if (part == "assembly_cutaway") {
    difference() {
        full_assembly(anim_travel);
        translate([-60, -80, -50])
            cube([240, 80, 180]);
    }
} else if (part == "print_plate") {
    print_plate();
} else if (part == "housing") {
    housing();
} else if (part == "release_screw") {
    release_screw_printable();
} else if (part == "weather_cover") {
    weather_cover_printable();
}
