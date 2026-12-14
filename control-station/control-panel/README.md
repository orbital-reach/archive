# Control Panel

The control panel the students fly the arm with.

| Folder or file | What is in it |
|---|---|
| [electronics](electronics/) | Its wiring and schematics ([below](#electronics)) |
| [box](box/) | Its wooden box: drawings, files to cut and print it, and CAD ([below](#box)) |
| [early-designs](early-designs/) | Early SolidWorks designs of the panel, and two layouts of its buttons |
| [control-panel-top-labelled.jpg](control-panel-top-labelled.jpg) | The top, with every control numbered as the manual numbers it. In the manual: [Control Panel](https://orbital-reach.github.io/manual/operate/control-panel.html) |
| [control-panel-build-guide.pdf](control-panel-build-guide.pdf), [control-panel-repair-guide.pdf](control-panel-repair-guide.pdf) | The team's guides ([below](#guides)) |

The panel's computer is drawn in
[computers-and-network](../../computers-and-network/).

## Electronics

| File | What it is |
|---|---|
| [control-panel-wiring.svg](electronics/control-panel-wiring.svg) | The panel's computer and its two boards, and what joins them |
| [control-panel-schematic.pdf](electronics/control-panel-schematic.pdf) | The full schematic of the panel as built. To edit it, open `control-panel-schematic-kicad/control-panel.kicad_pro` in KiCad |

Both are in the manual, on [Control Panel Wiring](https://orbital-reach.github.io/manual/hardware/control-panel-wiring.html),
with tables of which control is on which pin.

### The Builders' Drawings

The panel's builders drew its schematic twice:
[by hand](electronics/builders-hand-drawn-schematic.pdf) while building
it, with photos of the boards, and later
[in KiCad](electronics/builders-kicad-schematic.pdf). Where they differ
from the schematic above, **go by the schematic**: it was drawn from
these and from testing the panel.

### Unbuilt Circuit Board

[electronics/unbuilt-circuit-board](electronics/unbuilt-circuit-board/):
a printed circuit board designed in KiCad to replace the panel's
hand-wired boards, never made. Its schematic, its two copper sides, a
print at actual size, and its KiCad files (`kicad/`); and
`earlier-kicad-project/`, a smaller KiCad project with one input chip. A circuit
board for the panel is one of the [future ideas](../../future-ideas/).

## Box

- [control-panel-mechanical-drawings.pdf](box/control-panel-mechanical-drawings.pdf):
  five sheets, in inches: the whole box with its parts list, the top with
  every hole's place and size, the walls, the clear cover, and the inside.
  **One mistake:** sheet 2's note 2 names holes 39 and 40 as the 3/16 in
  holes; they are 32 and 33, the screws that hold the clear cover.
- [box/build-files](box/build-files/): the files to make the box. The
  laser-cut files are in inches: send them to the cutter at 100%.
- [box/cad](box/cad/): open `Orbital_Reach_Control_Box.SLDASM` in
  SolidWorks. For other CAD programs, the STEP in `build-files/7_3d_model`
  is the same box; its `README.txt` says which sizes were estimated from a
  photo.

| Build files folder | What is in it |
|---|---|
| `1_walls` | The four walls, and the fan's hole pattern |
| `2_panel` | The top, with every control's hole, also laid out for 24 x 18 and 32 x 18 in laser beds, and as a 3D model |
| `3_rails` | The rails the circuit boards sit on |
| `4_acrylic` | The clear cover, cut from 3 mm cast acrylic |
| `5_poster` | The printed top: the PDF to print at actual size, and the PowerPoint to change its labels |
| `6_pi_shelf` | The 3D printed shelf for the panel's computer |
| `7_3d_model` | The whole box as a 3D model (STEP), and a SolidWorks macro that rebuilds it |
| `8_parts_list` | The panel's parts list, with part numbers, prices and links. What was actually bought is in the [purchase log](../../reports-and-logs/) |

## Guides

| File | What it is | In the manual |
|---|---|---|
| [control-panel-build-guide.pdf](control-panel-build-guide.pdf) | Building the box, the top and the clear cover, and fitting the controls. Not the wiring | not in the manual |
| [control-panel-repair-guide.pdf](control-panel-repair-guide.pdf) | Opening the panel, replacing a control, and closing it again | [Control Panel Part Replacement](https://orbital-reach.github.io/manual/maintain/replace-panel-parts.html) |

**Mistakes in the repair guide's table of faults:** it names an Arduino
Mega and a 5 V supply for the lights, which the panel does not have (its
computer reads every control itself, and its lights run on 12 V), and
says the emergency stop switches off the whole system, where it does not
reach the control station. For faults, use the manual's
[Control Panel Problems](https://orbital-reach.github.io/manual/fix/control-panel.html).
