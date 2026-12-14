# Computers and Network

The exhibit's three computers, each drawn with its sockets and the cord
in each, and the exhibit's own network that joins them to each other and
to the rest: what is on it, at which address, and by which cable.

## Computers

| File | What it shows | Kept up to date in |
|---|---|---|
| [camera-computer.svg](camera-computer.svg) | The camera computer (a Raspberry Pi 4 B) from above, each socket and its cord | the manual, [Camera Computer Replacement](https://orbital-reach.github.io/manual/maintain/replace-the-camera-computer.html) |
| [control-panel-computer.svg](control-panel-computer.svg) | The control panel's computer (a Raspberry Pi 3 B+) from above, each socket and its cord | the manual, [Control Panel Computer Replacement](https://orbital-reach.github.io/manual/maintain/replace-the-panel-computer.html) |
| [station-computer-sockets.svg](station-computer-sockets.svg) | The station computer's sockets by shape, each with its cord | the manual, [Station Computer Replacement](https://orbital-reach.github.io/manual/maintain/replace-the-station-computer.html) |

The cables into the station computer from the rest of the student desk
are drawn in [control-station](../control-station/); the control panel's
own wiring, in its folder there.

## Network

Written on 2026-12-09 from the notes in
[orbital-reach/code](https://github.com/orbital-reach/code), as they stood
that day. If the exhibit has changed since, those notes, and the
teachers' manual's
[Power and Network](https://orbital-reach.github.io/manual/hardware/power-and-network.html)
page, are the newer ones.

**No password is written here, and none should be.** See
[Passwords](#passwords), below.

![The router in the middle, with the station computer, the camera computer and the arm's computer cabled to it. The control panel's computer is cabled to the station computer instead. The three smart plugs and the lights board are on the router's Wi-Fi. By USB: the game controller, keyboard and mouse into the station computer; the cameras' USB hub into the camera computer, with the four corner cameras in the hub; and the arm's USB strip into the arm, with the wrist and overhead cameras, the flashlight board and the lidar in the strip.](network.svg)

### The Router

A **TP-Link Archer**, in the enclosure's lower level. It has **no
internet**: its internet port stays empty, and nothing at the exhibit
needs any.

| Setting | Value |
|---|---|
| Its own address | `192.168.0.1`, mask `255.255.255.0` |
| Its settings page | `http://192.168.0.1`, from the station computer's browser |
| Handing out addresses (DHCP) | on |
| 2.4 GHz Wi-Fi | on, named **`arm-wireless`**, WPA2 |
| 5 GHz Wi-Fi, and the guest network | off |
| Address reservation | the lights board (named `led-strips` in the router's list) at `192.168.0.180` |

### Addresses

| Device | Address | Cable or Wi-Fi | Where the address comes from |
|---|---|---|---|
| Station computer, router side | `192.168.0.220` and `192.168.50.220` | a network cable from its **USB network adapter** to the router | set on the computer (its profile `Wired connection 1`) |
| Station computer, panel side | `192.168.0.221` | a network cable from its **own network socket** to the control panel's computer | set on the computer (its profile `panel-direct`) |
| Control panel's computer (Raspberry Pi 3 B+) | `192.168.0.73` | that cable, straight to the station computer: **not on the router** | its own fallback address, which it takes when nothing hands it one |
| Camera computer (Raspberry Pi 4 B) | `192.168.0.246` | a network cable to the router | set on the computer once its set-up program (`new_camera_pi_setup.py`) has run on its card; before that, from a router reservation for its network card |
| The arm's computer (the Jetson inside the myCobot 280 JN) | `192.168.50.2` | a network cable to the router | set on the arm (its profile `laptop-direct`) |
| Lights board (ESP32, `led-strips`) | `192.168.0.180` | the router's Wi-Fi | the router's reservation, above |
| Smart plugs 1, 2 and 3 | whatever the router hands out | the router's Wi-Fi | found by their Matter node numbers: 1 CAMERAS, 2 REAL ARM, 3 ROOM LIGHTS |
| Flashlight board (ESP32) | none | USB, on the arm's USB strip | reached through the arm's computer |

The two network cables into the station computer must not swap: the
router's goes into the USB adapter, the control panel's into the
computer's own socket.

The station computer and the camera computer talk over ROS 2 on one ROS
domain; the station computer keeps its number in
`~/.config/arm_station/ros.env`.

### Passwords

Every password (the computers', the router's, the Wi-Fi's, the GitHub and
email accounts') is in **the exhibit's password list**, a private
repository: <https://github.com/orbital-reach/passwords>. Only the
organization's owners, and people given that repository, can open it.
The teachers' manual's
[GitHub Access](https://orbital-reach.github.io/manual/maintain/github-access.html)
page says who those are, and its
[Lost Passwords](https://orbital-reach.github.io/manual/fix/lost-passwords.html)
page says how to get back into each thing without it.

The full router settings, for setting up a new router, are in that list
too, and in the code repository's `docs/password-list.md` ("Router
settings"), which holds no values.

### Where This Came From

- The router's settings and the addresses: `docs/password-list.md`
  ("Router settings") and `docs/station-computer-replacement.md`
  (section 4) in the code repository
- The arm's address: `docs/mycobot-hardware.md` (section 2, and the undo
  table's row 22)
- The control panel's computer: `docs/control-panel.md` (section 14, "The
  board and the cable")
- The drawing: the teachers' manual's
  `docs/hardware/images/network.svg`, last changed 2026-12-11
