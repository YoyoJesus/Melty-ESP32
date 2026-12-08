# MELTDOWN Pit and Inspection Checklist

KSU Combat Robotics 1 lb Antweight. Print this page and bring it. Details for each check are in the [bench guide](bench-guide.md).

## Before leaving for the event

- [ ] 7-step failsafe test passed on blocks, with the transmitter-off stop time written down (rule limit 2.0 s). [Bench guide step 4](bench-guide.md#step-4-the-7-step-failsafe-test)
- [ ] Spin-down from full speed measured under 60 s.
- [ ] Robot weighed on a calibrated scale at or under 453.6 g, teeth and battery fitted.
- [ ] Settings saved to flash (`show`, then `save`) and the `show` output copied for reference.
- [ ] Hazard Bot pre-approval sent, with the organizers' written reply printed.

## Pack

- [ ] Robot, both tooth covers and the lock box
- [ ] FS-i6 transmitter with fresh batteries
- [ ] Charged 3S packs, a LiPo charger and a LiPo-safe bag
- [ ] Spare teeth, M3 x 30 countersunk bolts and M3 nuts
- [ ] Spare M2 and M3 screws, heat-set inserts and battery straps
- [ ] Hex keys, small screwdrivers and the screw switch driver
- [ ] USB cable and a laptop with PlatformIO for the serial console
- [ ] Spare tires or wheels and hubs
- [ ] Soldering iron, solder and heat shrink
- [ ] Printed hazard document and this checklist

## At inspection

- [ ] Tooth covers on and the robot sitting in the lock box
- [ ] Battery pack factory sealed, not swollen, rigidly strapped
- [ ] Pack at or under 13.05 V
- [ ] Screw switch cuts all power and is reachable without hands near the teeth
- [ ] Weight check passed
- [ ] Failsafe shown to officials: transmitter off stops the robot
- [ ] Officials agree the covers and lock box count as the weapon lock

## Before each match

- [ ] Battery charged and voltage checked
- [ ] Tooth bolts tight and teeth not bent
- [ ] Nothing proud of either face, wheels spin free
- [ ] Lid screws tight, no pinched wires
- [ ] Transmitter on and bound, SwA down (disarmed)
- [ ] Tooth covers stay on until the robot is in the arena

## Arena

1. Place the robot, remove both tooth covers, then close the screw switch.
2. Leave the arena. Arm only after the door closes: left stick down, right stick full left, SwA up.
3. After the match: SwA down, wait for a dead stop, open the screw switch, then fit the tooth covers before lifting the robot.

## After each match

- [ ] Robot back in the lock box with covers on
- [ ] Battery unplugged and put on charge
- [ ] Teeth, bolts, pillars and shell checked for cracks or bending
- [ ] Tires and hubs checked, set screws tight
- [ ] If driving felt off, pull the `log` over USB with BEC power disconnected

## Powered testing in the pits

Only on test blocks with the wheels clear, and only with the teeth covered or the robot in the lock box. Never spin the robot up outside the arena.
