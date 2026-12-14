# Arm

The robot arm, a myCobot 280 JN, and everything on it.

| Folder | What is in it |
|---|---|
| [end-plate](end-plate/) | The 3D printed plate on the arm's end, which holds the camera, the flashlight and a tool ([below](#end-plate)) |
| [electronics-box](electronics-box/) | The box the electronics of the arm's end live in: the magnet's, the flashlight's and the rest ([below](#electronics-box)) |
| [gripper-test-boxes](gripper-test-boxes/) | Boxes printed to test the gripper with, as a SolidWorks part and an STL |
| [magnet-bench-test](magnet-bench-test/) | A test of whether a magnet held near a joint disturbs it, run on the arm alone: its instructions (`README.txt`) and two logs |

## Drawings

| File | What it shows | In the manual |
|---|---|---|
| [arm-cords.svg](arm-cords.svg) | What plugs into the arm's base and into its USB strip | [Arm Cords](https://orbital-reach.github.io/manual/hardware/arm-cords.html) |
| [flashlight-board-wiring.svg](flashlight-board-wiring.svg) | The flashlight board: the flashlight, the door switch, the motion sensor and the magnet | [Flashlight Board Wiring](https://orbital-reach.github.io/manual/hardware/flashlight-board-wiring.html) |
| [flashlight-switch.svg](flashlight-switch.svg) | The transistor that switches the flashlight | the same page |

## End Plate

- [end-plate](end-plate/): pictures of the plate assembled, taken apart,
  with the lidar, with the magnet, and from above and each side.
- [end-plate/cad](end-plate/cad/): its SolidWorks files. Open
  `assem_arm-end_empty_v1`, `assem_arm-end_lidar_v1` or
  `assem_arm-end_magnet_v1` for the plate alone, with the lidar or with
  the magnet. Also there: every version of the camera plate
  (`camera-mount_v2` to `_v5`; the manual's is `_v4`), the light cap that seals the flashlight's loose wires
  (`light-cap_v1`), and models of the camera, flashlight and lidar. Its
  STLs are in millimetres.
- [end-plate/cad/stl-in-inches](end-plate/cad/stl-in-inches/): two STLs
  saved in inches. **Scale them by 25.4 before printing**, or they print
  far too small.

To print the plate's parts, the manual's
[Arm End Plate](https://orbital-reach.github.io/manual/hardware/arm-end.html) page has each one's STL.

## Electronics Box

[electronics-box](electronics-box/): the box (`electronics-box_v1`) and
its lid (`box-lid_v1`), each as a SolidWorks part, an STL and a `.3mf`
print file.
