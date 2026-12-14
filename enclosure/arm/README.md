# Arm

The robot arm (a myCobot 280 JN), in the [enclosure](../): what plugs into
it, the flashlight board on it, the 3D printed plate on its end, the box
its tools' electronics live in, the boxes printed to test its gripper, and
a bench test of the magnet.

## Drawings

| File | What it shows | Kept up to date in |
|---|---|---|
| [arm-cords.svg](arm-cords.svg) | What plugs into the arm's base, and into its USB strip | the manual, [Arm Cords](https://orbital-reach.github.io/manual/hardware/arm-cords.html) |
| [flashlight-board-wiring.svg](flashlight-board-wiring.svg) | The flashlight board (an ESP32): the flashlight, the door switch, the motion sensor and the magnet's driver | the manual, [Flashlight Board Wiring](https://orbital-reach.github.io/manual/hardware/flashlight-board-wiring.html) |
| [flashlight-switch.svg](flashlight-switch.svg) | The transistor that switches the flashlight | the same page |

## End Plate

[end-plate](end-plate/) holds pictures of the 3D printed plate on the
arm's end, drawn from the team's SolidWorks files: assembled, taken
apart, with the lidar, with the magnet, and from above and from each
side. Kept up to date in the manual's
[Arm End Plate](https://orbital-reach.github.io/manual/hardware/arm-end.html)
page; drawn by the code repository's `scripts/arm_end_drawings.py`.

Its CAD is in [end-plate/cad](end-plate/cad/), from a team member's
working folder for the ME 4783 course, received 2026-12-11: the plate and
its tools in SolidWorks, with their assemblies. Open
`assem_arm-end_empty_v1`, `assem_arm-end_lidar_v1` or
`assem_arm-end_magnet_v1` for the plate alone, with the lidar or with the
magnet; `assem_lidar_v1` and `assem_magnet_v1` are the two tools alone,
and `lidar-cam-assem` an early camera plate (`camera-mount_v2`) with the
lidar's plate. Every part these assemblies use is in the same folder.
Also there: the camera plate from version 2 to 5, the flashlight strap
(`camera-mount-bottom_v1`), the cable guard, the tool adapter, the lidar
and magnet plates, the magnet post, spacers, the LEGO pin, the vibration
mounts (`vibration-mnt_v1` and `_v2`), the light cap (`light-cap_v1`),
which goes on the end of the flashlight to seal its loose wires, and
models of the camera, flashlight and lidar. STLs of several, in
millimetres. The manual's Arm
End Plate page has an STL and the SolidWorks part of each of the plate's
eight printed parts.

[end-plate/cad/stl-in-inches](end-plate/cad/stl-in-inches/) holds two
STLs from the team's *Draft Submission Documentation*, its "Camera Mount
Print" folder: `camera-mount_v5` and `ShieldPart`. **Saved in inches**: a
slicer reads an STL as millimetres, so these print 25.4 times too small
unless scaled. The same folder's inch STLs of `camera-mount_v4`,
`intermediate-mnt_v1` and `vibration-mnt_v2` are not kept: the millimetre
STLs in `end-plate/cad` are the same parts.

## Electronics Box

[electronics-box](electronics-box/) holds the box the electronics of the
arm's end live in: the magnet's, the flashlight's and the rest. The box
(`electronics-box_v1`) and its lid (`box-lid_v1`), each in SolidWorks,
as an STL and as a `.3mf` print file. From the same ME 4783 folder.

## Gripper Test Boxes

[gripper-test-boxes](gripper-test-boxes/) holds `gripper-test_v1`, a set
of boxes printed to test the gripper on, in SolidWorks and as an STL.
From the same ME 4783 folder.

## Bench Test

| Folder | What it is |
|---|---|
| [magnet-bench-test](magnet-bench-test/) | The arm's magnet bench test of 2026-10-02: its instructions (`README.txt`), as they were on the USB stick it ran from, and two logs it wrote. The dates in the logs' names are the arm's clock, which was wrong. The program is the code repository's `scripts/mycobot_bench.py`, and the write-up its `docs/mycobot-hardware.md`, section 11 |
