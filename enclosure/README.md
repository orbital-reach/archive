# Enclosure

The enclosure the arm works in, and everything in it: its structure (frame,
walls, lid, floor), its power and lights, the mount its cameras attach to,
the arm, and the payloads and backdrop posters of the missions.

| Folder | What it holds |
|---|---|
| [structure](structure/) | The frame, walls, lid and floor: the team's drawings of each part, with the parts list; the SolidWorks model; and the team's guide to putting it together and taking it apart ([below](#structure)) |
| [power-and-lights](power-and-lights/) | Power from the wall, and the room lights ([below](#power-and-lights)) |
| [ceiling-camera-mount](ceiling-camera-mount/) | The mount the cameras attach to on the enclosure's roof, in SolidWorks ([below](#ceiling-camera-mount)) |
| [arm](arm/) | The robot arm: what plugs into it, the flashlight board on it, the 3D printed plate on its end with that plate's CAD, the box the electronics of its tools live in, the boxes printed to test the gripper, and a bench test of the magnet. Its own README lists its files |
| [payloads-and-backdrops](payloads-and-backdrops/) | The team's guides to the payloads and to the backdrop posters, and its catalog of 3D printed models ([below](#payloads-and-backdrops)) |

The router and the smart plugs sit in the enclosure's lower level; where
each device is on the network is in
[computers-and-network](../computers-and-network/).

## Structure

### Guide

| File | What it is | In the manual |
|---|---|---|
| [enclosure-instructions.pdf](structure/enclosure-instructions.pdf) | The team's guide to the enclosure: opening it, lifting the lid off, changing the posters and the floor; then how its aluminium frame and walls are put together, and how to take it apart. 15 pages, drawn from the CAD model. Dated 2026-12-11 | the first part, in [Backdrop Posters](https://orbital-reach.github.io/manual/reproduce/backdrop-posters.html); taking it apart is only here |

### Drawings of Its Parts

[structure/part-drawings](structure/part-drawings/) holds the team's
SolidWorks drawings of the enclosure's parts, numbered 1 to 11, and the
whole enclosure's parts list. The eleven drawings are one sheet each, in
inches, all drawn by Thomas Rice on 2026-12-11, and are kept as they were
made. How many of a part the enclosure has is from the parts list. Each
drawing's SolidWorks file (`.SLDDRW`) is in [structure/cad](structure/cad/),
with the model.

| File | No. | What it shows |
|---|---|---|
| [frame.pdf](structure/part-drawings/frame.pdf) | 1 | The frame of 6063 aluminium extrusions, from the front, the side and above, with the spacing of its crossbars |
| [lid.pdf](structure/part-drawings/lid.pdf) | 2 | The lid, of 3/4 in birch plywood, with its size and its one round hole |
| [floor.pdf](structure/part-drawings/floor.pdf) | 3 | The floor, of 1/4 in birch plywood |
| [internal-wall.pdf](structure/part-drawings/internal-wall.pdf) | 4 | An inside wall, of 1/8 in cast acrylic |
| [outer-wall-12in-hinged.pdf](structure/part-drawings/outer-wall-12in-hinged.pdf) | 5 | The 12 in outer wall with holes for the door's hinges, of 1/8 in cast acrylic, like every outer wall |
| [outer-wall-24in-hinged.pdf](structure/part-drawings/outer-wall-24in-hinged.pdf) | 6 | The 24 in outer wall with holes for the door's hinges |
| [outer-wall-12in.pdf](structure/part-drawings/outer-wall-12in.pdf) | 7 | A 12 in outer wall, with the holes that mount it on the extrusions; three of them |
| [outer-wall-24in.pdf](structure/part-drawings/outer-wall-24in.pdf) | 8 | A 24 in outer wall; three of them |
| [outer-wall-6in-cutouts.pdf](structure/part-drawings/outer-wall-6in-cutouts.pdf) | 9 | A 6 in outer wall with openings for a fan and a cable grommet; two of them |
| [outer-wall-6in-hinged.pdf](structure/part-drawings/outer-wall-6in-hinged.pdf) | 10 | The 6 in outer wall with holes for hinges |
| [outer-wall-6in-door.pdf](structure/part-drawings/outer-wall-6in-door.pdf) | 11 | The 6 in outer wall on the door |
| [parts-list.pdf](structure/part-drawings/parts-list.pdf) | | The whole enclosure's parts, from its SolidWorks assembly (`Enclosure assembly v2`): 25 items, each with its name, what it is and how many |

The frame's and the lid's drawings first came in the team's *Draft
Submission Documentation* when it was downloaded again on 2026-12-11, as
pictures (PNG) with their SolidWorks drawings. When it was downloaded on
2026-12-13 the team had replaced those pictures with the PDFs here, and
added the other nine drawings, the parts list and a newer `Lid.SLDDRW`.

### CAD

[structure/cad](structure/cad/) holds the enclosure's SolidWorks model:
open `Enclosure assembly v2.SLDASM`. Its frame, walls, lid, floor, door
sensor, lock mount, fan and grommet, and simple models of the arm
(`mycobotbase`, `mucobotlink1`, `mycobotlink3` to `6`). Also
`Enclosure assembly v2.STEP`, the whole assembly for any CAD program, and
the SolidWorks drawings (`.SLDDRW`) of the parts drawn in
[structure/part-drawings](structure/part-drawings/). From the team's
*Draft Submission Documentation*, received 2026-12-11; the drawings came
when it was downloaded again, that evening and on 2026-12-13.

## Power and Lights

| File | What it shows | Kept up to date in |
|---|---|---|
| [power-distribution.svg](power-and-lights/power-distribution.svg) | Power from the wall, through the relay that the emergency stop cuts, to the surge protector in the enclosure; the router and the three smart plugs on it, and what each plug powers | the manual, [Power and Network](https://orbital-reach.github.io/manual/hardware/power-and-network.html) |
| [room-lights-wiring.svg](power-and-lights/room-lights-wiring.svg) | The lights board, its MAX485, the two lighting decoders and the LED strips on the enclosure's ceiling and floor | the manual, [Room Lights Wiring](https://orbital-reach.github.io/manual/hardware/room-lights-wiring.html) |

## Ceiling Camera Mount

[ceiling-camera-mount](ceiling-camera-mount/) holds the mount the cameras
attach to on the enclosure's roof, in SolidWorks, with an STL of each
part: the base, in three parts (`base-top_v1`, `base-mid_v1`,
`base-bot_v1`), the latch arm (`latch-arm_v1`) and, in `add/`, a camera
back (`uno-cam-back_v1`). Its two assemblies are `mnt-assem_v1` and
`mnt-assem_v2`. From a team member's working folder for the ME 4783
course, received 2026-12-11.

## Payloads and Backdrops

What goes inside the enclosure for the missions: the payloads the arm
picks up, the posters on its walls, floor and ceiling, and the 3D printed
models. The team's guides to them, as handed over on 2026-12-11.

| File | What it is | In the manual |
|---|---|---|
| [payload-setup-and-enclosure-decorating-guide.pdf](payloads-and-backdrops/payload-setup-and-enclosure-decorating-guide.pdf) | Getting payloads ready (magnets, steel washers), hanging them from the ceiling, putting things on the walls, keeping them within the arm's reach, moon rocks for the digger, laying the moon floor, and making new payloads. 14 pages, with photos. Dated 2026-12-07 | [Payload Setup](https://orbital-reach.github.io/manual/reproduce/payload-setup.html), and [Moon Floor Tiles](https://orbital-reach.github.io/manual/reproduce/parts/moon-floor-tiles/) |
| [space-backdrop-poster-guide.pdf](payloads-and-backdrops/space-backdrop-poster-guide.pdf) | How the nine sets of backdrop posters for the enclosure's walls, floor and ceiling were made with Claude, an AI assistant, from NASA pictures; how to make a new set, print it and put it up. Dated 2026-11-30 | [Backdrop Posters](https://orbital-reach.github.io/manual/reproduce/backdrop-posters.html) |
| [3d-model-catalog.pdf](payloads-and-backdrops/3d-model-catalog.pdf) | Every 3D printed part: a picture, its size, its print settings and where the model came from. Dated 2026-12-07 | [3D Printed Parts](https://orbital-reach.github.io/manual/reproduce/parts/), one page for each part |

How to change the posters and the floor inside the enclosure is also in
the enclosure's own guide, [above](#guide).
