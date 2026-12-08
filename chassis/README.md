# Melty chassis

The [OpenSCAD model](melty_chassis.scad) is a 128 mm round printed shell, 34 mm tall, with a 4 mm wall with two bolt-on steel teeth. The wheels and motor shafts sit fully inside the wall, and the treads reach the floor through slots in both faces, so the robot drives either side up.

Set `part` to `body`, `lid`, `tooth`, `tooth_dxf` (2D, export as DXF), `tooth_cover` or `lock_box` to export a printable or cuttable part, or `assembly` for a color-coded preview with stand-in components. Exports at the default parameters are in [`stl/`](stl): `body.stl` and `lid.stl` in print orientation, `tooth.stl` and the flat `tooth.dxf` (in mm) for cutting, `tooth_cover.stl` and `lock_box.stl`. Set `part` to `lock_preview` to see the robot in the lock box with covers fitted. Re-export them after changing any parameter. The assembly also shows screws, nuts, inserts, the XT30 and routed wiring. Set `vendor_cad_dir` to a folder of vendor STLs (GY-521, Repeat screw switch, 5 mm LED) to use them in the preview. An empty path uses simple stand-ins. Vendor files are not part of this repo.

## Drive

- **Wheels:** two BaneBots **T40P-175BA-HS4**, 1-5/8 in (41.3 mm) by 0.4 in, 50A, 1/2 in hex mount. A 40A version is sold as T40P-174BO-HS4. [Wheel](https://banebots.com/banebots-wheel-1-5-8-x-0-4-1-2-hex-mount-50a-black-blue/) · [T40 catalog](https://banebots.com/wheels/t40-wheels-hubs/t40-wheels/)
- **Hubs:** T40H-SM41 for the 4 mm Gecko shaft, or T40H-SM61 for the 6 mm shaft. [4 mm hub](https://banebots.com/hub-hex-series-40-set-screw-4mm-shaft-1-wide/) · [6 mm hub](https://banebots.com/hub-hex-series-40-set-screw-6mm-shaft-1-wide/)
- **Layout:** the two Geckos sit side by side, 13.5 mm either side of the center line, each pointing out to its own wheel. This lets each motor's length overlap the other's, which is what brings the diameter down from 184 mm. The wheels, with 1.5 mm clearance, set the minimum diameter for a 4 mm wall. The shell is point-symmetric: rotating it 180 degrees maps every drive part onto its twin.
- **Clearance:** the axles sit at mid-height, so each tread stands 3.64 mm proud of each face before tire compression.
- **Scrub:** because the wheels are offset 13.5 mm from the center line, each tire slides sideways a little as the robot spins, about 0.32 of its rolling speed. Expect some lost top speed and extra tread wear.

## Spin speed and sensor

Just 'Cuz Robotics lists the Gecko at 1,100 ± 55 rpm at 12 V with no load. [Gecko](https://justcuzrobotics.com/products/dartbox-gecko) Each tread rolls along a line 41.4 mm from the spin axis, so that is an upper bound of about 548 rpm for the robot, or about 604 rpm at the motor's upper tolerance on a full 12.6 V charge. At the default 10 mm accelerometer radius, 604 rpm gives about 4.1 g, well inside the MPU-6050's ±16 g range that the firmware uses. Real speed will be lower because of load, scrub and battery sag.

The GY-521 hangs under the lid on two short posts, in a 1.2 mm lid recess, with its chip 10 mm from the spin axis. That matches the firmware's default `radiusM` of 0.010. Measure the real chip position after assembly and set `radiusM` to match.

## Teeth

Two teeth, opposite each other, keep the spinning mass balanced without a counterweight. Each is a flat 1/4 in (6.35 mm) plate lying at mid-height, so it strikes at the same height either side up.

- **Fit:** the tooth slides in from outside through a slot in the wall and into a solid printed pillar. Two M3 countersunk bolts pass through the lid, the pillar, the tooth and the floor into nuts trapped in the floor. The same bolts also hold the lid. Impact loads go into the bolts in shear and into the pillar, not into the thin wall.
- **Shape:** 18 mm wide where it leaves the shell, narrowing to a 10 mm flat tip 10 mm past the shell. The tip is symmetric, so it works in either spin direction. The longer reach puts more leverage on the two bolts, so check them for bending after every fight.
- **Material:** hardened tool steel (O1 or A2, hardened and tempered) or AR500 plate both hold an edge and resist bending. Titanium (Grade 5) is about 44% lighter but softer at the tip. Each steel tooth is about 18.7 g, or about 10.5 g in titanium. Waterjet or laser cutting from `stl/tooth.dxf` is the simplest route. Order two.
- **Weapon lock and stand:** a two-part lock, both parts printed in a high-visibility color (neon orange or yellow).
  - `tooth_cover`: a cap that slips over the exposed part of each tooth and seats against the shell, about 4 g in PETG. Fit one on each tooth whenever the robot is out of the arena.
  - `lock_box`: an open stand the robot rests in. It holds the shell on a ring outside the wheels, so the treads hang 4.4 mm above the stand floor and cannot touch anything, and channels around the covered teeth stop the robot from turning. The screw switch stays reachable from above. The stand is 163 x 134 x 25 mm.

  KSU section 4 requires a high-visibility weapon lock, blade covers in the pits and an elevated stand for powered testing outside the arena. Confirm with officials at inspection that they accept this as the weapon lock.
- **Hazard Bot question:** KSU requires pre-approval when rotating weapon mass is over 50% of robot weight. On a melty the whole robot spins, so ask the organizers in writing whether that counts the whole robot or only the teeth. The [pre-approval request](../docs/meltdown-hazard-bot-preapproval.pdf) treats the whole robot as weapon mass and covers the retention, bearing load and burst containment checks the rules ask for.

## Electronics layout

| Part | Position |
| --- | --- |
| 3S 450 mAh battery (45 x 24 x 21 mm) | Flat on the +Y side, held by two straps through floor slots |
| ESP32 DevKitC, no pin headers | Standing on its long edge on the -Y side, wires soldered straight to the pads |
| FS-iA6B receiver | Standing on edge beside the ESP32, separated by a printed rib |
| Repeat dual ESC | Flat in the free corner beside the right wheel |
| Repeat screw switch | Hanging from the lid in the free corner beside the left wheel |
| Heading LEDs | Two LEDs at the same spot, one in the lid and one in the floor |

The estimated center of mass, including modeled wiring and hardware, sits about 1.6 mm from the spin axis toward the battery. Check balance with everything installed.

The ESP32's USB port faces sideways inside the shell, so remove the lid to plug in for tuning. Disconnect battery power first, as described in the [bench guide](../docs/bench-guide.md).

**Heading LEDs:** wire both to GPIO27, each with its own resistor, keeping the total pin current within the bench guide's 12 mA limit (about 6 mA each). That way one is visible from above whichever side is up. The LEDs don't need to sit at the front. Every point on a melty spins past every direction, and the firmware lights the LED while its heading estimate is inside the `ledArcRad` window. Calibration with `phaseRad` then lines up stick-forward with the lit arc. They sit at 155 degrees because that is the only rim spot with nothing above or below it in both the lid and the floor.

## Estimated weight

Printed parts use the exported solid volume at an assumed PETG density of 1.27 g/cm³, which is an upper bound for normal infill. Screws, nuts, inserts and teeth use their modeled volume at steel (7.85 g/cm³), brass (8.5 g/cm³) or titanium (4.43 g/cm³) density. Wiring uses the modeled route length plus 25% for slack and solder tails, with copper area by gauge and silicone insulation (about 7.0 g/m for 20 AWG, 4.6 g/m for 22 AWG and 1.4 g/m for 28 AWG). Rows marked allowance are guesses to replace with scale readings.

| Item | Grams |
| --- | ---: |
| Printed body | 123.2 |
| Printed lid | 35.9 |
| Two 4 mm Gecko motors | 107.4 |
| Two T40 1-5/8 in wheels (0.33 oz each) | 18.7 |
| Two T40 hubs (allowance, weight not published) | 10.0 |
| 3S 450 mAh pack with its leads and XT30 | 42.0 |
| ESP32 DevKitC without headers (allowance) | 13.0 |
| FS-iA6B (allowance) | 15.0 |
| Repeat dual ESC (allowance) | 7.0 |
| GY-521 (allowance) | 3.0 |
| Screw switch (allowance) | 4.0 |
| Two LEDs and resistors (allowance) | 1.0 |
| Two 1/4 in steel teeth | 37.3 |
| Steel screws and nuts: 4 M3 x 30 and 4 M3 x 6 countersunk, 4 M3 nuts, 10 M2 pan head | 12.6 |
| Four M3 brass heat-set inserts | 2.1 |
| Wiring: 20 AWG power, 22 AWG motor, 28 AWG signal | 4.1 |
| Robot-side XT30 (allowance) | 1.5 |
| Battery straps (allowance) | 2.0 |
| Solder, heat shrink, tape and foam (allowance) | 4.0 |
| **Estimated total** | **443.8** |
| **Margin under 453.6 g** | **9.8** |

Titanium teeth bring the margin to about 26 g. Printing in nylon instead of PETG would also save roughly 16 g. Weigh the finished robot.

## Wiring

| Run | Gauge | Conductors | Routed length (mm) |
| --- | --- | ---: | ---: |
| Battery positive to XT30 to switch | 20 AWG | 1 | 16 |
| Switch and battery negative to ESC | 20 AWG | 2 | 108 |
| Motor A to ESC | 22 AWG | 2 | 99 |
| Motor B to ESC | 22 AWG | 2 | 16 |
| ESC signal and BEC to ESP32 | 28 AWG | 4 | 16 |
| iBUS receiver to ESP32 | 28 AWG | 3 | 25 |
| GY-521 to ESP32 | 28 AWG | 4 | 14 |
| Heading LEDs to ESP32 | 28 AWG | 2 | 123 |

The long runs cross over the top of motor A in the 3.6 mm gap under the lid, then drop to the ESC through the space between motor A's plate and motor B. Lay them flat, side by side, and tie them down so the lid cannot pinch them. The GY-521 and top LED wires go between the lid and the body, so leave enough slack to lift the lid off. Gauges are suggestions sized for the ESC's 4 A burst rating.

## Dimensions to verify

Values marked `// MEASURE` in the model are starting allowances.

| Part | Measure |
| --- | --- |
| Wheels and hubs | Installed hub and wheel width, gearbox-face-to-hub spacing, set-screw engagement, loaded clearance on both faces. |
| Gecko motors | Shaft variant, face boss diameter, bolt clocking, terminal length behind the can. |
| Teeth | Plate thickness as bought, slot fit, M3 x 30 countersunk bolt length against the 6.6 mm nut trap depth. |
| Gecko face screws | Thread size and depth. The model assumes M2 x 7. |
| XT30 | Mated pair envelope. The model assumes 16 x 10 x 5.2 mm. |
| Battery | Wrapped size, lead exit and connector bend room. |
| ESP32 and receiver | Board envelopes standing on edge, wire exit room beside the headerless ESP32, antenna routing. |
| GY-521 | Hole pitch, chip offset from the holes, solder and wire depth over the motor. |
| Switch and LEDs | Driver access hole, switch lead depth, LED diameter and length. |
| Inserts | M3 heat-set insert pilot diameter and depth. |

## Printing

Print a PETG fit check first. For the competition shell, nylon (PA or PA-CF) holds up better to repeated impacts and keeps the tooth pillars from cracking, but needs its own fit print because it shrinks differently. TPU is not a good fit here because the tooth bolts need a stiff pillar. The body prints floor-down and the lid prints outside-face-down. The tooth slots bridge across the pillars and need no support.

## Assembly

1. Install the four M3 heat-set inserts in the lid posts. Thread the battery straps through the floor slots.
2. Bolt each Gecko to its plate through the wheel slot, then fit the hub and wheel.
3. Stand the ESP32 and receiver in their channels, fit the ESC, seat the battery and tighten the straps. Leave the battery unplugged.
4. Fit the GY-521, switch and top LED to the lid and the bottom LED to the floor. Wire the switch in battery positive.
5. Drop M3 nuts into the floor traps, slide each tooth in through its wall slot, fit the lid and run the four tooth bolts and four lid screws.
6. Check that nothing sits proud of either face, then follow the bench guide's bring-up steps on blocks. [Bench guide](../docs/bench-guide.md#7-bring-up-and-test-sequence)
