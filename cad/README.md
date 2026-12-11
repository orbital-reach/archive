# CAD

The original CAD files (SolidWorks, STEP) for what the teachers' manual does
not offer, such as the enclosure. Parts a teacher may print again, such as
the payloads, are in the manual instead:
<https://orbital-reach.github.io/manual/reproduce/parts/>.

SolidWorks assemblies find their parts by file name, so every file keeps
the name it was made with, inside a folder dated by when it arrived.

| Folder | What it holds |
|---|---|
| [2026-12-11-enclosure](2026-12-11-enclosure/) | The enclosure's SolidWorks model: open `Enclosure assembly v2.SLDASM`. Its frame, walls, lid, floor, door sensor, lock mount, fan and grommet, and simple models of the arm (`mycobotbase`, `mucobotlink1`, `mycobotlink3` to `6`). Also `Enclosure assembly v2.STEP`, the whole assembly for any CAD program. From the team's *Draft Submission Documentation*, received 2026-12-11. `Frame.SLDDRW` and `Lid.SLDDRW`, the SolidWorks drawings of the frame and of the lid, came when that package was downloaded again the same evening; pictures of both are in [fabrication](../fabrication/) |
| [2026-12-11-control-panel-box](2026-12-11-control-panel-box/) | The control panel's wooden box in SolidWorks: open `Orbital_Reach_Control_Box.SLDASM`. Its 22 parts: the walls, the panel, the clear cover (`Acrylic_Overlay`), the rails and the blocks they sit on, the corner blocks, the cross strip, the two circuit boards (`Perfboard_1_4x8in` and `_2`), the fan, the cable grommet and the Raspberry Pi 3 B+. The same 22 parts as the STEP model in the panel's [build files](../fabrication/2026-12-11-control-panel-build-files/) (`7_3d_model`), whose `README.txt` says which sizes are exact and which were estimated from a photo; here the estimated parts' names lose the STEP's `_ESTIMATE`. From the team's *Draft Submission Documentation*, downloaded again on 2026-12-11 |
| [2026-12-11-arm-end-prints](2026-12-11-arm-end-prints/) | Five STLs from the same package, its "Camera Mount Print" folder: `camera-mount_v4` and `_v5`, `intermediate-mnt_v1`, `vibration-mnt_v2` and `ShieldPart`. **Saved in inches**: a slicer reads an STL as millimetres, so these print 25.4 times too small. Millimetre copies of the first, third and fourth are in `2026-12-11-me4783` |
| [2026-12-11-me4783](2026-12-11-me4783/) | A team member's working folder from the ME 4783 course, received 2026-12-11. The arm's end plate and its tools in SolidWorks, with their assemblies (`assem_arm-end_empty_v1`, `_lidar_v1`, `_magnet_v1`, `assem_lidar_v1`, `assem_magnet_v1`): the camera plate from version 2 to 5, the flashlight strap (`camera-mount-bottom_v1`), the cable guard, the tool adapter, the lidar and magnet plates, the magnet post, spacers, the LEGO pin, and models of the camera, flashlight and lidar. STLs of several, in millimetres; the manual's [Arm End Plate](https://orbital-reach.github.io/manual/hardware/arm-end.html) page has an STL and the SolidWorks part of each of the plate's eight printed parts. A camera mount in `cam mnt/`, an electronics box, a flashlight box, a light cap, vibration mounts and test prints. Early models of the control panel and of the student desk, with the desk's parts list (`desk part list.xlsx`) and two layouts of the panel's buttons (`button_lay*.docx`) |

Not kept here, because their makers publish them: the datasheets of the
camera, the lidar and the arm, and the camera maker's own 3D model of the
camera (`B0385.STEP`).
