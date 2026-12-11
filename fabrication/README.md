# Fabrication

How the enclosure and other parts were built and put together: assembly
steps, drawings, cut lists and parts lists.

The team's guides to building things are with their other guides, in
[guides](../guides/):

- [control-panel-build-guide.pdf](../guides/2026-12-06-control-panel-build-guide.pdf):
  the control panel's wooden box, its top, poster and clear cover, and
  fitting its controls
- [enclosure-instructions.pdf](../guides/2026-12-11-enclosure-instructions.pdf):
  how the enclosure's frame and walls go together, and how to take it apart

The control panel's build files, which the build guide names, are in
[2026-12-11-control-panel-build-files](2026-12-11-control-panel-build-files/),
as the team handed them over (`Orbital_Reach_Build_Files.zip`, its files
dated 2026-12-06 and the parts list 2026-12-07; received 2026-12-11). The
laser-cut files are in inches, with cut lines in red hairline; send them
to the cutter at 100%.

| Folder | What it holds |
|---|---|
| `1_walls` | The box's four walls on one 24 x 16 in board (`.svg`, `.dxf`), and the 80 mm fan hole with its four screw holes, alone and placed for a 32 x 18 in bed |
| `2_panel` | The panel top, 19 x 15 in with every control's hole (`.svg`, `.dxf`), placed for 24 x 18 and 32 x 18 in beds too; and as a 3D model (`.step`) with the two screw holes through the clear cover |
| `3_rails` | The two rails the circuit boards sit on, and three 2 x 4 in slabs, on one 24 x 16 in board |
| `4_acrylic` | The clear cover over the panel, cut from 3 mm cast acrylic, its cut-outs fitting round the controls |
| `5_poster` | The printed top: `..._19x15.pdf` to print at actual size, `.pptx` to change its labels, and a picture of it |
| `6_pi_shelf` | The 3D printed shelf for the panel's Raspberry Pi 3 B+ (`.stl`, in millimetres, and `.step`) |
| `7_3d_model` | The whole box as a 22-part model (`.step`, in millimetres), a SolidWorks macro that rebuilds its parts and assembly (`.bas`), a picture, and a `README.txt` saying which sizes are exact and which were estimated from a photo |
| `8_parts_list` | The panel's controls, with prices and where they were bought (`.xlsx`). Five of its links (the key switch, the toggles and their covers, the lit buttons and the indicator lights) are not the ones in the purchase log below, which holds what was bought |

## Drawings

| File | What it is |
|---|---|
| [2026-12-11-control-panel-mechanical-drawings.pdf](2026-12-11-control-panel-mechanical-drawings.pdf) | The control panel's box, in five sheets: the whole box with its parts list; the panel's top, with a table giving every hole's place and size; the walls, with the fan's opening; the clear cover, with a table of its cut-outs; and the inside, with the rails, circuit boards and computer shelf. In inches |
| [2026-12-11-enclosure-frame-drawing.png](2026-12-11-enclosure-frame-drawing.png) | The enclosure's aluminium frame, from the front, the side and above, with the spacing of its crossbars. A picture of `Frame.SLDDRW` in [cad/2026-12-11-enclosure](../cad/2026-12-11-enclosure/). In inches |
| [2026-12-11-enclosure-lid-drawing.png](2026-12-11-enclosure-lid-drawing.png) | The enclosure's lid, with its size and its one round hole. A picture of `Lid.SLDDRW`, beside the frame's. In inches |

All three came in the team's *Draft Submission Documentation* when it was downloaded again on 2026-12-11, and were made that day.

**A correction to the control panel's drawings:** on sheet 2, note 2 says holes 39 and 40 are drilled after cutting, 3/16 in. In that sheet's own table those are two buttons (CLOSE GRIPPER and BACK); the two 3/16 in holes are 32 and 33, the strip screws that hold the clear cover.

## Purchase Log

The project's purchase log is [2026-12-11-bom.xlsx](2026-12-11-bom.xlsx)
(received 2026-12-11 as `bom.xlsx`): every part bought from 2026-09-15
to 2026-12-07, for the whole exhibit, with the date it was asked for and
last updated, how many, its link, its cost and the running total. Three
things were taken out before it was added here: the column saying who
bought each part, the column saying whether each had arrived, and one
link to an order's invoice (row 131, 175 M5 screws). Its layout was then
made easier to read: column widths, dates as 2026-10-02, costs in
dollars, each link shown by its shop's name, the header row frozen, with
filters. The 31 rows typed in from receipts, all bought at Home Depot,
say `Home Depot (receipt)` where the others have a link.

A column was added, **Shop's Part Number**: the shop's own number for
the part. For 121 of the 127 rows with a link it is taken from the link
(Amazon's ASIN, Home Depot's item number, and Adafruit's, eBay's, Ace
Hardware's and Target's). The 31 receipt rows, and the corner braces,
whose link is a Home Depot search, have the Home Depot number of a
product near in name and price, found on Home Depot's site (search
results, 2026-12-11), not read from a receipt or an order: `likely`
where the listed price was the price paid, `closest` where it was only
near, and for a few rows far from it. Each of those cells has a comment
naming the product and its listed price. The other 6 rows say
`unknown`: the arm and its two grippers from Elephant Robotics, the
shielding from Aircraft Spruce, the lidar from RobotShop, and the M5
screws whose invoice link was taken out. The other values are as
received; only the running total is rounded to the cent.

## CAD

The enclosure's and the control panel box's CAD models are in [cad](../cad/).
