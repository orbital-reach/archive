# Diagrams

Every drawing of how the exhibit is wired, powered and laid out, gathered
in one place. Each file's name starts with the date it was last changed
where it came from; these are copies, taken on 2026-12-09. **Where one
differs from the teachers' manual, the manual is newer**: the manual's
copies are the ones kept up to date.

The drawings that open in a browser (`.svg`, `.png`, `.jpg`, `.pdf`) need
nothing installed. The `.kicad_*` files open in KiCad 7 or newer.

The network (addresses, cables, Wi-Fi, where the passwords are) is in its
own folder: [network](../network/).

## Enclosure Wiring in One File

| File | What it shows | Kept up to date in |
|---|---|---|
| [enclosure-wiring.pdf](2026-12-11-enclosure-wiring.pdf) | The enclosure's wiring in one PDF of 10 pages, for the project's final report: power distribution, the network and USB cables, the arm's cords, the flashlight board and the room lights, each with its drawing and connection tables. Made from the manual's Hardware pages as they stood at manual commit `e648a55`. The control panel is not in it | not kept up to date: where it differs from the manual's pages, the manual is newer |

## Enclosure Power

| File | What it shows | Kept up to date in |
|---|---|---|
| [power-distribution.svg](enclosure-power/2026-12-09-power-distribution.svg) | Power from the wall, through the relay that the emergency stop cuts, to the surge protector in the enclosure; the router and the three smart plugs on it, and what each plug powers | the manual, [Power and Network](https://orbital-reach.github.io/manual/hardware/power-and-network.html) |
| [control-station.svg](enclosure-power/2026-12-06-control-station.svg) | The student desk: its two surge protectors, the station computer and every cable into it, the control panel's two supplies | the same page |

## Control Panel

| File | What it shows | Kept up to date in |
|---|---|---|
| [control-panel-wiring.svg](control-panel/2026-12-06-control-panel-wiring.svg) | The panel's computer and its two boards, and what joins them | the manual, [Control Panel Wiring](https://orbital-reach.github.io/manual/hardware/control-panel-wiring.html) |
| [control-panel-schematic.pdf](control-panel/2026-12-11-control-panel-schematic.pdf) | The panel's full schematic, five sheets, drawn in KiCad. Revision 2, which takes the fuse, GPIO 18's pull-up, the displays' current resistors, the ROTATE knob's CLK and DT, the ADC's ADDR pin and the 74HCT125's unused gate from the builders' KiCad drawing below | the same page; made by the manual repository's `scripts/panel_schematic.py` |
| [schematic-sheets](control-panel/schematic-sheets/) | The same five sheets as pictures | the same |
| [schematic KiCad files](control-panel/2026-12-11-schematic-kicad/) | The schematic itself, to open in KiCad. Open `control-panel.kicad_pro` | the same |
| [capstone-control-board.pdf](control-panel/2026-11-16-capstone-control-board.pdf) | *Capstone Control Board*: the panel as its builders drew it by hand while building it, a cover and six pages: the Pi's pins, the input registers, the controls' wiring, the output side (lights and displays), and photos of the two boards with their wires marked. Made 2026-11-16 (the PDF's own date), received 2026-11-21 | kept as it was made. The schematic above was drawn from it and from testing the panel; where they differ, the schematic is right: the manual's [Control Panel Wiring](https://orbital-reach.github.io/manual/hardware/control-panel-wiring.html), "Where the Panel Differs From the Builders' Drawing" |
| [builders-kicad-schematic.pdf](control-panel/2026-12-10-builders-kicad-schematic.pdf) | The panel's schematic as its builders drew it in KiCad, revision 4, eleven sheets: the Pi and the power, the ADC and sliders, the five input chips, the three light banks and the three display drivers. Gives the fuse (3 A slow-blow, 5 x 20 mm), the 10 kΩ pull-up on GPIO 18, which every 74HC595's output enable is on, the displays' 68 kΩ current resistors, the ROTATE knob's CLK (IR1.B) and DT (IR1.C), the ADC's ADDR pin on GND, and the 74HCT125's unused fourth gate with its enable and input on GND (the hand drawing had the enable on +5 V). Does not say which control or light is on which chip pin, and names the controls only by number (SW1 to SW41). Dated 2026-12-10 on its sheets, received 2026-12-11; only the PDF | kept as it was made. It agrees with the manual's schematic where the hand drawing did not: switch 1 on GPIO 3, the ADC's SDA on GPIO 21 and SCL on GPIO 20, and the three 74HC595s chained. The manual's schematic takes the six things above from it, and says which control and light is on which chip pin as measured on the panel. Its barrel jack, J2, is the connector at the 12 V supply's end of the panel's 12 V cable, whose other end is in a screw terminal on the output board, J1 in the manual's schematic |
| [control-panel-top-artwork.jpg](control-panel/2026-12-05-control-panel-top-artwork.jpg) | The artwork printed on the panel's top: where every stick, button, switch, knob, display and light is | the code repository, `docs/control-panel/` |
| [control-panel-top-labelled.jpg](control-panel/2026-12-05-control-panel-top-labelled.jpg) | The same, each part with the number or letter the manual uses for it | the manual, [Control Panel](https://orbital-reach.github.io/manual/operate/control-panel.html) |
| [circuit-board](control-panel/circuit-board/) | A printed circuit board drawn in KiCad in October 2026 to replace the panel's breadboard: its schematic, its two copper sides, a print at actual size for checking parts against, and its KiCad files; and an earlier KiCad project of 2026-10-26, from a team member's course folder. **As of 2026-12-09 the notes record no board made from it**; the panel as built is the one in the files above | the code repository, `pcb/` and `docs/control-panel-pcb.md` |

## Room Lights

| File | What it shows | Kept up to date in |
|---|---|---|
| [room-lights-wiring.svg](room-lights/2026-12-06-room-lights-wiring.svg) | The lights board, its MAX485, the two lighting decoders and the LED strips | the manual, [Room Lights Wiring](https://orbital-reach.github.io/manual/hardware/room-lights-wiring.html) |

## The Arm

| File | What it shows | Kept up to date in |
|---|---|---|
| [arm-cords.svg](arm/2026-12-01-arm-cords.svg) | What plugs into the arm's base, and into its USB strip | the manual, [Arm Cords](https://orbital-reach.github.io/manual/hardware/arm-cords.html) |
| [flashlight-board-wiring.svg](arm/2026-12-09-flashlight-board-wiring.svg) | The flashlight board (an ESP32): the flashlight, the door switch, the motion sensor and the magnet's driver | the manual, [Flashlight Board Wiring](https://orbital-reach.github.io/manual/hardware/flashlight-board-wiring.html) |
| [flashlight-switch.svg](arm/2026-12-06-flashlight-switch.svg) | The transistor that switches the flashlight | the same page |
| [end-plate](arm/end-plate/) | The 3D printed plate on the arm's end, from the team's SolidWorks files: assembled, taken apart, with the lidar, with the magnet, and from above and each side | the manual, [Arm End Plate](https://orbital-reach.github.io/manual/hardware/arm-end.html); drawn by the code repository's `scripts/arm_end_drawings.py` |

## Computers and the Game Controller

| File | What it shows | Kept up to date in |
|---|---|---|
| [camera-computer.svg](computers/2026-12-09-camera-computer.svg) | The camera computer (a Raspberry Pi 4 B) from above, each socket and its cord | the manual, [Camera Computer Replacement](https://orbital-reach.github.io/manual/maintain/replace-the-camera-computer.html) |
| [control-panel-computer.svg](computers/2026-12-09-control-panel-computer.svg) | The control panel's computer (a Raspberry Pi 3 B+) from above, each socket and its cord | the manual, [Control Panel Computer Replacement](https://orbital-reach.github.io/manual/maintain/replace-the-panel-computer.html) |
| [station-computer-sockets.svg](computers/2026-12-09-station-computer-sockets.svg) | The station computer's sockets by shape, each with its cord | the manual, [Station Computer Replacement](https://orbital-reach.github.io/manual/maintain/replace-the-station-computer.html) |
| [game-controller.svg](game-controller/2026-12-09-game-controller.svg) | The game controller (a Logitech F310), each part named | the manual, [Arm Controls](https://orbital-reach.github.io/manual/operate/control-the-arm.html) |
