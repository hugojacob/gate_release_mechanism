# Driveway Gate Motor Disengaging Mechanism (Mark 3 — Manual Screw + €0.05 Coin)

[![Open in 3D Viewer](https://img.shields.io/badge/3D_Viewer-OpenSCAD_WASM-blue?logo=openscad)](https://hugojacob.github.io/openscad-viewer/?repo=hugojacob/gate_release_mechanism&file=gate_release_mechanism.scad)

Parametric 3D-printable PETG replacement for a broken sliding driveway gate motor manual-release (clutch disengaging) mechanism, modeled in **OpenSCAD 2021.01** for a **Bambu Lab P1S (0.4 mm nozzle, PETG, 100% support-free)**.

**[Interact & Customize in 3D (Browser WebAssembly)](https://hugojacob.github.io/openscad-viewer/?repo=hugojacob/gate_release_mechanism&file=gate_release_mechanism.scad)**

![Closed & Covered Assembly](preview_assembly_closed.png)
![Disengaged (Screwed In) Assembly](preview_assembly_open.png)
![3-Part Print Plate](preview_print_plate.png)

> **Design Overview:** Pure-axial manual hand screw actuator with an embedded **5-cent Euro coin (€0.05)** metal wear pad—completely eliminating sideways pin thrust, lever breakage, pivot pins, and E-clips in just **3 support-free printed parts**. Pre-generated STL files are available on the [GitHub Releases](https://github.com/hugojacob/gate_release_mechanism/releases) page, or can be rebuilt locally with `make`.

---

## 1. Coordinate System & Reference Conventions

All dimensions are in **millimeters (mm)** unless noted.

- **Origin `(0, 0, 0)`**: Center of the **single left mounting screw hole** on the flat grey aluminum mounting face of the gate motor.
- **`+X`**: Rightward along the motor mounting plate (left screw → motor pin → right pair of screws → padlock staple).
- **`+Y`**: Vertically **UP** (toward sky) on the installed motor; **`-Y`** is **DOWN** (toward ground).
- **`+Z`**: **OUTWARD** away from the flat motor mounting face toward the user; **`-Z`** is **INWARD** into the motor bore.
- **Screw travel `screw_travel`**:
  - `0.0 mm`: Screw **retracted** (`Z_coin = +0.5 mm`, `1.5 mm` clear of rest pin → gate motor **engaged**, weather cover fits & padlocks shut).
  - `11.5 mm` (~`1.9` clockwise turns): Screw **fully seated against hard stop collar** (`Z_coin = -11.0 mm`, pushing the steel pin a full `10.0 mm` / `1 cm` inward → gate motor **disengaged** hands-free, self-locking at any depth).

---

## 2. Motor Interface & Measured Host Envelope

All motor dimensions were calibrated from ruler photos in `reference_photos/` with parallax correction cross-verified against the flat underside of the original broken housing.

### 2.1 Mounting Screw Pattern (3 × M5 Threaded Holes — LOCKED)
| Feature | X (mm) | Y (mm) | Thread / Counterbore | Notes |
|---|---|---|---|---|
| Left single screw | `0.0` | `0.0` | M5 (`5.4 mm` clearance / `16.0 mm` counterbore) | Fits up to `15 mm` DIN 9021 M5 fender washers |
| Right top screw | `60.0` | `+20.0` | M5 (`5.4 mm` clearance / `16.0 mm` counterbore) | `6.5 mm` solid PETG seat (`7.5 mm` depth -> flush) |
| Right bottom screw | `60.0` | `-20.0` | M5 (`5.4 mm` clearance / `16.0 mm` counterbore) | Vertical spacing = `40.0 mm` (LOCKED — never move) |

### 2.2 Central Motor Bore & Spring-Loaded Release Pin
| Feature | Dimension | Notes |
|---|---|---|
| Steel release pin center | `(31.0, 0.0)` | Aligned horizontally with left screw (`Y = 0`) |
| Steel pin diameter | `~9.0 mm` | Rounded hemispherical steel tip |
| Steel pin rest tip `Z` | `~ -1.0 mm` | Parametric via `pin_rest_z` |
| Target inward push stroke | **`10.0 mm` (`1 cm` max)** | Pushes pin purely axially along `-Z` to `Z = -11.0 mm` |
| Outer circular aluminum bore | **`46.0 mm` ID** | `~28 mm` deep to 6204-style bearing (`7.0 mm` radial clearance around the `32 mm` screw!) |

---

## 3. Mark 3 Mechanical & Weatherproof Specification

### 3.1 Heavy-Duty Asymmetric Buttress Power Screw (`release_screw.stl`)
- **Zero sideways force:** Centered directly over `(pin_x, pin_y) = (31.0, 0.0)` so 100% of the force drives straight down the pin axis (`-Z`), with **`6.0 mm` radial clearance** inside the `46 mm` motor bore.
- **Asymmetric Buttress Power Thread (`M34 × 6.0 mm` pitch, `2.40 mm` depth, `42°` load flank / `22°` back flank):**
  - **Optimized for unidirectional heavy axial thrust:** The load-bearing flank (`42°` from horizontal → `48°` print overhang, crisp on Bambu P1S) cuts radial bursting force by `10%`, while the upward-facing (`0°` overhang!) `22°` back flank frees pitch space for a massive **`2.40 mm` deep tooth** (`2.05 mm/side` radial bite — **`+64%` deeper** against thread jump-out than standard M32×5!).
  - **`2.23×` axial bearing area (`754 mm²`) & `1,536 mm²` root shear area** across **`3.67` full engaged turns** inside the raised **`22.0 mm` tall hoop-reinforced nut tower** (`43.0 mm` OD, `4.15 mm` solid hoop wall + `45°` base stiffening collar).
  - **Uniform `0.353 / 0.354 mm` perpendicular flank clearance** + `0.35 mm` radial clearance for buttery-smooth spin right off the build plate.
  - **100% self-locking & super quick:** `3.4°` lead angle (`<< 11°` PETG friction angle), only **`~1.9` turns** for the full `11.5 mm` travel (`33.33 mm` PETG shaft / **`33.50 mm` including protruding €0.05 coin**; `46.33 mm` overall screw height), driven by the unchanged **`56 mm × 13 mm` 3-wing tri-lobe ergonomic hand knob** with a built-in **hard depth stop** against the `22.0 mm` nut tower at `Z_coin = -11.0 mm`.

### 3.2 Recessed 5-Cent Euro Coin (€0.05) Steel Wear Pad
- **Official €0.05 dimensions:** `21.25 mm` diameter × `1.67 mm` thick (copper-plated steel).
- **Glue slot geometry:** **`21.65 mm` ID × `1.50 mm` deep** circular recess facing **straight up** on the top of `release_screw.stl` (`3.78 mm` solid PETG radial wall even at the thread root).
- **100% metal-on-metal pin contact:** The `1.67 mm` steel coin sits **`0.17 mm` proud** of the PETG rim so the steel clutch pin spins exclusively against the copper-plated steel coin—zero PETG wear or galling.
- **Mechanical glue features:** Shallow `0.4 mm` cross-hatched glue anchor grooves on the pocket floor + two `2.2 mm` rim vents so excess superglue or 2-part epoxy escapes cleanly and the coin seats dead-flat.

### 3.3 Weatherproof Shield Housing & Full-Depth Dome Cover (`housing.stl` + `weather_cover.stl`)
- **Footprint:** Smooth 128-segment pebble contour, `X ∈ [-14.5, +108.0] mm` (`122.5 mm` long) × `Y ∈ [-34.5, +34.5] mm` (`69.0 mm` wide) — fits completely inside the motor's `[-15, +127] × [-35.5, +37.4]` grey recess.
- **Full-depth motor-face enclosure (`Z = 0..55.0 mm`):** `housing.stl` is inset `2.8 mm` around its 360° perimeter so the `2.4 mm` thick smooth rounded dome cover (`6.5 mm` 10-band support-free dome fillet) slides **all the way down to `Z = 0`** against the aluminum motor plate.
- **Single-padlock tamper & weather seal:** Covers all 3 M5 mounting screws, the `22 mm` threaded nut tower, and the retracted `56 mm` tri-lobe knob (`+1.5 mm` vertical wall clearance above the knob, `+2.85 mm` radial wall clearance). Locked by a small padlock (`4.0–6.5 mm` shackle) through the gusseted housing staple (`X = 85.0 mm`), complete with an internal labyrinth collar, external U-shaped rain-diversion channel, and bottom (`-Y`) condensation weep notch.

---

## 4. Key OpenSCAD Parameters (`gate_release_mechanism.scad`)

| Parameter | Default | Purpose |
|---|---|---|
| `part` | `"assembly"` | `"assembly"`, `"assembly_cutaway"`, `"print_plate"`, `"housing"`, `"release_screw"`, `"weather_cover"` |
| `screw_travel` | `0.0` | Interactive preview travel (`0.0` retracted → `11.5 mm` fully disengaged) |
| `left_screw_x`, `left_screw_y` | `0.0`, `0.0` | Left single M5 screw coordinates |
| `right_screw_x`, `right_top_screw_y`, `right_bot_screw_y` | `60.0`, `+20.0`, `-20.0` | Right pair M5 screw coordinates (LOCKED — never move) |
| `screw_hole_d`, `screw_head_d`, `screw_seat_z` | `5.4`, `16.0`, `6.5` | M5 hole, washer counterbore (up to 15 mm fender washer), solid seat |
| `pin_x`, `pin_y`, `pin_rest_z`, `target_push_stroke` | `31.0`, `0.0`, `-1.0`, `10.0` | Motor steel pin coordinates and `10 mm` (`1 cm`) max push depth |
| `thread_od`, `thread_pitch`, `thread_depth`, `thread_clr` | `34.0`, `6.0`, `2.40`, `0.35` | Heavy-duty `42°/22°` asymmetric buttress power thread (`0.353/0.354 mm` perp clearance) |
| `coin_d`, `coin_t`, `coin_clr`, `coin_pocket_depth` | `21.25`, `1.67`, `0.20`, `1.50` | 5-cent Euro coin (€0.05) pocket dimensions |
| `knob_od`, `knob_h` | `56.0`, `13.0` | High-torque 3-wing tri-lobe ergonomic hand knob dimensions |

---

## 5. 3D Printing & Export Instructions (Bambu Lab P1S, 0.4 mm Nozzle, PETG)

### 5.1 Support-Free Print Orientations (Pre-Oriented in STLs)
| File | Orientation | Print & Structural Rationale |
|---|---|---|
| `housing.stl` | Flat on back (`Z = 0` motor face on bed) | Flat mounting face; `22 mm` hoop-reinforced `M34×6` `42°/22°` buttress female thread & teardrop padlock hole print 100% support-free |
| `release_screw.stl` | **Knob-down** (`Z_print = 0` flat knob top on bed) | Textured PEI `56 mm` tri-lobe knob; `M34×6` `42°/22°` buttress male thread; **€0.05 coin pocket prints face-up** with zero bridges or overhangs |
| `weather_cover.stl` | **Upside-down** (flat outer dome roof on bed) | 100% support-free; sculpted `6.5 mm` 10-band rounded dome fillet & `2.4 mm` (6-perimeter) walls |
| `all_parts_print_plate.stl` | Combined ~125 × 205 mm layout | Prints all 3 parts together on one 256 × 256 mm Bambu P1S bed |

### 5.2 Recommended Bambu Studio Settings
- **Material:** Dark/black UV-resistant **PETG**
- **Nozzle:** `0.4 mm` | **Layer height:** `0.20 mm` (or `0.16 mm` for ultra-silky threads)
- **Supports:** **OFF**
- **Wall loops:** **5–6** (`2.0–2.4 mm` solid outer walls — makes thread flanks 100% solid PETG!)
- **Infill:** **35–40% Gyroid**

### 5.3 Regenerating STLs via Makefile / OpenSCAD CLI (macOS)
Use the included [`Makefile`](Makefile) to rebuild all STLs and previews:
```bash
make              # Build housing.stl, release_screw.stl, weather_cover.stl + all_parts_print_plate.stl
make parts        # Build only the 3 individual part STLs
make plate        # Build only all_parts_print_plate.stl
make previews     # Render preview PNGs
make clean        # Remove generated STL files
# Override OpenSCAD path if needed:
make OPENSCAD=/usr/local/bin/openscad
```

---

## 6. Assembly & Usage Steps
1. **Glue the 5-cent Euro coin (€0.05):** Degrease the coin with rubbing alcohol, apply a small amount of 2-part epoxy or gel cyanoacrylate (superglue) into the cross-grooved recess on the tip of `release_screw`, and press the coin flat until seated (excess glue vents through the twin rim notches; `0.17 mm` of steel sits cleanly proud).
2. **Thread check:** Spin `release_screw` through `housing` a couple of times off the motor to burnish the PETG threads (optional tiny smear of dry PTFE or silicone grease on the threads).
3. **Mount on motor:** Bolt `housing` flat against the grey aluminum motor plate using the 3 existing M5 screws + washers (all 3 screw counterbores remain completely accessible even with the release screw installed!).
4. **Normal (motor engaged) operation:** Unscrew `release_screw` counterclockwise until retracted (`Z_coin ≈ +0.5 mm`, ~`1.9` turns out), slip `weather_cover` straight over the housing & knob down to the motor plate, and lock with a small padlock on the staple.
5. **Manual release (disengage gate):** Unlock & remove `weather_cover`, then turn `release_screw` clockwise ~`1.9` turns until the knob collar seats snugly against the `22 mm` nut tower (`10.0 mm` / `1 cm` axial push). The screw locks hands-free at any depth.
