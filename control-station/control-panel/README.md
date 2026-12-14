# Control Panel

The control panel the students fly the arm with, on the
[control station](../)'s desk: its electronics, its top, its wooden box,
the team's guides to building and repairing it, and its early designs.

| Folder or file | What it holds |
|---|---|
| [electronics](electronics/) | How the panel is wired: its wiring drawing, its schematic as built, the builders' own two drawings of the schematic, and a circuit board drawn for it but not made ([below](#electronics)) |
| [box](box/) | The panel's wooden box: drawings, build files and CAD ([below](#box)) |
| [early-designs](early-designs/) | The panel's early designs ([below](#early-designs)) |
| [control-panel-top-labelled.jpg](control-panel-top-labelled.jpg) | The panel's top ([below](#top)) |
| [control-panel-build-guide.pdf](control-panel-build-guide.pdf), [control-panel-repair-guide.pdf](control-panel-repair-guide.pdf) | The team's guides ([below](#guides)) |

The panel's computer (a Raspberry Pi 3 B+) is drawn with the exhibit's
other computers, in [computers-and-network](../../computers-and-network/).

## Electronics

Everything in [electronics](electronics/) is about the panel's circuit.
There is one schematic of the panel as built, drawn from its builders'
two drawings and from testing the panel; the builders' two are kept
beside it as they made them. The circuit board in
`unbuilt-circuit-board` is a different thing: a board drawn to replace
the panel's breadboard, which was never made (below).

### Wiring and Schematic

| File | What it is | Kept up to date in |
|---|---|---|
| [control-panel-wiring.svg](electronics/control-panel-wiring.svg) | The panel's computer and its two boards, and what joins them | the manual, [Control Panel Wiring](https://orbital-reach.github.io/manual/hardware/control-panel-wiring.html) |
| [control-panel-schematic.pdf](electronics/control-panel-schematic.pdf) | The panel's full schematic as built, five sheets, drawn in KiCad. Revision 2, which takes the fuse, GPIO 18's pull-up, the displays' current resistors, the ROTATE knob's CLK and DT, the ADC's ADDR pin and the 74HCT125's unused gate from the builders' KiCad drawing below | the manual, [Control Panel Wiring](https://orbital-reach.github.io/manual/hardware/control-panel-wiring.html); made by the manual repository's `scripts/panel_schematic.py` |
| [control-panel-schematic-kicad](electronics/control-panel-schematic-kicad/) | The schematic above itself, to open in KiCad: open `control-panel.kicad_pro` | the same |

### The Builders' Drawings

| File | What it is | How it stands |
|---|---|---|
| [builders-hand-drawn-schematic.pdf](electronics/builders-hand-drawn-schematic.pdf) | *Capstone Control Board*: the panel as its builders drew it by hand while building it, a cover and six pages: the Pi's pins, the input registers, the controls' wiring, the output side (lights and displays), and photos of the two boards with their wires marked. Made 2026-11-16 (the PDF's own date), received 2026-11-21 | kept as it was made. The schematic above was drawn from it and from testing the panel; where they differ, the schematic is right: the manual's [Control Panel Wiring](https://orbital-reach.github.io/manual/hardware/control-panel-wiring.html), "Where the Panel Differs From the Builders' Drawing" |
| [builders-kicad-schematic.pdf](electronics/builders-kicad-schematic.pdf) | The panel's schematic as its builders drew it in KiCad, revision 4, eleven sheets: the Pi and the power, the ADC and sliders, the five input chips, the three light banks and the three display drivers. Gives the fuse (3 A slow-blow, 5 x 20 mm), the 10 kΩ pull-up on GPIO 18, which every 74HC595's output enable is on, the displays' 68 kΩ current resistors, the ROTATE knob's CLK (IR1.B) and DT (IR1.C), the ADC's ADDR pin on GND, and the 74HCT125's unused fourth gate with its enable and input on GND (the hand drawing had the enable on +5 V). Does not say which control or light is on which chip pin, and names the controls only by number (SW1 to SW41). Dated 2026-12-10 on its sheets, received 2026-12-11; only the PDF | kept as it was made. It agrees with the manual's schematic where the hand drawing did not: switch 1 on GPIO 3, the ADC's SDA on GPIO 21 and SCL on GPIO 20, and the three 74HC595s chained. The manual's schematic takes the six things above from it, and says which control and light is on which chip pin as measured on the panel. Its barrel jack, J2, is the connector at the 12 V supply's end of the panel's 12 V cable, whose other end is in a screw terminal on the output board, J1 in the manual's schematic |

### The Circuit Board That Was Not Made

[electronics/unbuilt-circuit-board](electronics/unbuilt-circuit-board/)
holds a printed circuit board drawn in KiCad in October 2026 to replace
the panel's breadboard, while the panel's lights, displays and key switch
were still being planned: its schematic, its two copper sides, a print at
actual size for checking parts against (all three dated 2026-10-26), and
its KiCad files (`kicad`, dated 2026-10-28). Also
`earlier-kicad-project`, a KiCad project from a team member's course
folder, dated 2026-10-26: one input chip on its schematic, and an empty
board. **As of 2026-12-09 the notes record no board made from it**, and
the team's ideas for future projects list a circuit board for the panel
as still to do ([future-ideas](../../future-ideas/)). The panel as built
is the one in the schematic above. Kept up to date in the code
repository, `pcb/` and `docs/control-panel-pcb.md`.

## Top

| File | What it shows | Kept up to date in |
|---|---|---|
| [control-panel-top-labelled.jpg](control-panel-top-labelled.jpg) | The panel's top: every stick, button, switch, knob, display and light, each with the number or letter the manual uses for it | the manual, [Control Panel](https://orbital-reach.github.io/manual/operate/control-panel.html) |

The top's artwork itself, to print, is the poster in the box's build
files (`5_poster`, below).

## Box

The panel's wooden box, in [box](box/).

| File | What it is |
|---|---|
| [control-panel-mechanical-drawings.pdf](box/control-panel-mechanical-drawings.pdf) | The box, in five sheets: the whole box with its parts list; the panel's top, with a table giving every hole's place and size; the walls, with the fan's opening; the clear cover, with a table of its cut-outs; and the inside, with the rails, circuit boards and computer shelf. In inches. It came in the team's *Draft Submission Documentation* when it was downloaded again on 2026-12-11, and was made that day |

**A correction to these drawings:** on sheet 2, note 2 says holes 39 and
40 are drilled after cutting, 3/16 in. In that sheet's own table those are
two buttons (CLOSE GRIPPER and BACK); the two 3/16 in holes are 32 and 33,
the strip screws that hold the clear cover.

[box/build-files](box/build-files/) holds the box's build files, which
the build guide (below) names, as the team handed them over
(`Orbital_Reach_Build_Files.zip`, its files dated 2026-12-06; received
2026-12-11), but for its parts list, which a later edition replaced
(`8_parts_list`, below). The laser-cut files are in inches, with cut lines
in red hairline; send them to the cutter at 100%. The zip's three preview
pictures (of the poster, of the flat panel and of the box) are not kept:
the poster's PDF and the drawings above show the same. The files keep the
names the team gave them, dates and all, because the build guide names
them.

| Folder | What it holds |
|---|---|
| `1_walls` | The box's four walls on one 24 x 16 in board (`.svg`, `.dxf`), and the 80 mm fan hole with its four screw holes, alone and placed for a 32 x 18 in bed |
| `2_panel` | The panel top, 19 x 15 in with every control's hole (`.svg`, `.dxf`), placed for 24 x 18 and 32 x 18 in beds too; and as a 3D model (`.step`) with the two screw holes through the clear cover |
| `3_rails` | The two rails the circuit boards sit on, and three 2 x 4 in slabs, on one 24 x 16 in board |
| `4_acrylic` | The clear cover over the panel, cut from 3 mm cast acrylic, its cut-outs fitting round the controls |
| `5_poster` | The printed top: `..._19x15.pdf` to print at actual size, and `.pptx` to change its labels |
| `6_pi_shelf` | The 3D printed shelf for the panel's Raspberry Pi 3 B+ (`.stl`, in millimetres, and `.step`) |
| `7_3d_model` | The whole box as a 22-part model (`.step`, in millimetres), a SolidWorks macro that rebuilds its parts and assembly (`.bas`), and a `README.txt` saying which sizes are exact and which were estimated from a photo |
| `8_parts_list` | The panel's parts list (`.xlsx`), the team's edition of the evening of 2026-12-11, which replaced the zip's of 2026-12-07: each control with a part number (CP-01 to CP-11), its Amazon number, price, link and what it is for; the box's materials and hardware (CM-01 to CM-12), without prices; and on a second tab the box's twelve made parts (CM-101 to CM-112), each with how it is made, its file in these folders where it has one, and its sheet of the mechanical drawings above. Five of its links (the key switch, the toggles and their covers, the lit buttons and the indicator lights) are not the ones in the project's purchase log, in [reports-and-logs](../../reports-and-logs/), which holds what was bought |

[box/cad](box/cad/) holds the box in SolidWorks: open
`Orbital_Reach_Control_Box.SLDASM`. Its 22 parts: the walls, the panel,
the clear cover (`Acrylic_Overlay`), the rails and the blocks they sit
on, the corner blocks, the cross strip, the two circuit boards
(`Perfboard_1_4x8in` and `_2`), the fan, the cable grommet and the
Raspberry Pi 3 B+. The same 22 parts as the STEP model in `7_3d_model`,
whose `README.txt` says which sizes are exact and which were estimated
from a photo; here the estimated parts' names lose the STEP's
`_ESTIMATE`. From the team's *Draft Submission Documentation*, downloaded
again on 2026-12-11.

## Guides

| File | What it is | In the manual |
|---|---|---|
| [control-panel-build-guide.pdf](control-panel-build-guide.pdf) | Building the control panel's wooden box, its top, poster and clear cover, and fitting the controls. Not its wiring. Dated 2026-12-06 | not in the manual: it is how the panel was made |
| [control-panel-repair-guide.pdf](control-panel-repair-guide.pdf) | Opening the control panel, swapping a broken control, and putting it back together. Dated 2026-12-06 | [Control Panel Part Replacement](https://orbital-reach.github.io/manual/maintain/replace-panel-parts.html), without the guide's table of faults (below) |

**A correction to the repair guide:** its table of faults names parts the
panel does not have: an Arduino Mega on a USB cable to the panel's
computer, and a 5 V supply for the lights. The panel's computer reads
every control itself, and its lights run on 12 V through a fuse. It also
says the wall's emergency stop switches off the whole system; it does not
reach the control station. Faults are in the manual's
[Control Panel Problems](https://orbital-reach.github.io/manual/fix/control-panel.html).

## Early Designs

[early-designs](early-designs/) holds the panel's early designs, from a
team member's working folder for the ME 4783 course, received 2026-12-11:
SolidWorks models of the panel (`control_panel`,
`control_panel-assembly-v1` and `-v2`, `control_panel-box_v3`,
`panel_layout_v1`), and two layouts of its buttons (`button_lay.docx`,
`button_lay_v2.docx`).
