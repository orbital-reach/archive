# Enclosure

The enclosure the arm works in: its power, its lights, drawings of its
parts, and how it goes together.

## Drawings

| File | What it shows | Kept up to date in |
|---|---|---|
| [power-distribution.svg](2026-12-09-power-distribution.svg) | Power from the wall, through the relay that the emergency stop cuts, to the surge protector in the enclosure; the router and the three smart plugs on it, and what each plug powers | the manual, [Power and Network](https://orbital-reach.github.io/manual/hardware/power-and-network.html) |
| [room-lights-wiring.svg](2026-12-06-room-lights-wiring.svg) | The lights board, its MAX485, the two lighting decoders and the LED strips on the enclosure's ceiling and floor | the manual, [Room Lights Wiring](https://orbital-reach.github.io/manual/hardware/room-lights-wiring.html) |

## Drawings of Its Parts

[part-drawings](part-drawings/) holds the team's SolidWorks drawings of
the enclosure's parts, numbered 1 to 11, and the whole enclosure's parts
list. The eleven drawings are one sheet each, in inches, all drawn by
Thomas Rice on 2026-12-11, and are kept as they were made. How many of a
part the enclosure has is from the parts list. Each drawing's SolidWorks file (`.SLDDRW`) is in
[cad](cad/), with the model.

| File | No. | What it shows |
|---|---|---|
| [frame.pdf](part-drawings/2026-12-11-frame.pdf) | 1 | The frame of 6063 aluminium extrusions, from the front, the side and above, with the spacing of its crossbars |
| [lid.pdf](part-drawings/2026-12-11-lid.pdf) | 2 | The lid, of 3/4 in birch plywood, with its size and its one round hole |
| [floor.pdf](part-drawings/2026-12-11-floor.pdf) | 3 | The floor, of 1/4 in birch plywood |
| [internal-wall.pdf](part-drawings/2026-12-11-internal-wall.pdf) | 4 | An inside wall, of 1/8 in cast acrylic |
| [outer-wall-12in-hinged.pdf](part-drawings/2026-12-11-outer-wall-12in-hinged.pdf) | 5 | The 12 in outer wall with holes for the door's hinges, of 1/8 in cast acrylic, like every outer wall |
| [outer-wall-24in-hinged.pdf](part-drawings/2026-12-11-outer-wall-24in-hinged.pdf) | 6 | The 24 in outer wall with holes for the door's hinges |
| [outer-wall-12in.pdf](part-drawings/2026-12-11-outer-wall-12in.pdf) | 7 | A 12 in outer wall, with the holes that mount it on the extrusions; three of them |
| [outer-wall-24in.pdf](part-drawings/2026-12-11-outer-wall-24in.pdf) | 8 | A 24 in outer wall; three of them |
| [outer-wall-6in-cutouts.pdf](part-drawings/2026-12-11-outer-wall-6in-cutouts.pdf) | 9 | A 6 in outer wall with openings for a fan and a cable grommet; two of them |
| [outer-wall-6in-hinged.pdf](part-drawings/2026-12-11-outer-wall-6in-hinged.pdf) | 10 | The 6 in outer wall with holes for hinges |
| [outer-wall-6in-door.pdf](part-drawings/2026-12-11-outer-wall-6in-door.pdf) | 11 | The 6 in outer wall on the door |
| [parts-list.pdf](part-drawings/2026-12-11-parts-list.pdf) | | The whole enclosure's parts, from its SolidWorks assembly (`Enclosure assembly v2`): 25 items, each with its name, what it is and how many |

The frame's and the lid's drawings first came in the team's *Draft
Submission Documentation* when it was downloaded again on 2026-12-11, as
pictures (PNG) with their SolidWorks drawings. When it was downloaded on
2026-12-13 the team had replaced those pictures with the PDFs here, and
added the other nine drawings, the parts list and a newer `Lid.SLDDRW`.

## Guide

| File | What it is | In the manual |
|---|---|---|
| [enclosure-instructions.pdf](2026-12-11-enclosure-instructions.pdf) | The team's guide to the enclosure: opening it, lifting the lid off, changing the posters and the floor; then how its aluminium frame and walls are put together, and how to take it apart. 15 pages, drawn from the CAD model | the first part, in [Backdrop Posters](https://orbital-reach.github.io/manual/reproduce/backdrop-posters.html); taking it apart is only here |

## CAD

[cad](cad/) holds the enclosure's SolidWorks model: open
`Enclosure assembly v2.SLDASM`. Its frame, walls, lid, floor, door sensor,
lock mount, fan and grommet, and simple models of the arm (`mycobotbase`,
`mucobotlink1`, `mycobotlink3` to `6`). Also `Enclosure assembly v2.STEP`,
the whole assembly for any CAD program, and the SolidWorks drawings
(`.SLDDRW`) of the parts drawn in
[part-drawings](part-drawings/). From the team's *Draft Submission
Documentation*, received 2026-12-11; the drawings came when it was
downloaded again, that evening and on 2026-12-13.
