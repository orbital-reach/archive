# Computers and Network

The exhibit's three computers, and the network that joins them.

## Computers

| File | What it shows | In the manual |
|---|---|---|
| [camera-computer.svg](camera-computer.svg) | The camera computer (a Raspberry Pi 4 B) from above, each socket and its cord | [Camera Computer Replacement](https://orbital-reach.github.io/manual/maintain/replace-the-camera-computer.html) |
| [control-panel-computer.svg](control-panel-computer.svg) | The control panel's computer (a Raspberry Pi 3 B+) from above, each socket and its cord | [Control Panel Computer Replacement](https://orbital-reach.github.io/manual/maintain/replace-the-panel-computer.html) |
| [station-computer-sockets.svg](station-computer-sockets.svg) | The station computer's sockets, each with its cord | [Station Computer Replacement](https://orbital-reach.github.io/manual/maintain/replace-the-station-computer.html) |

## Network

![The router in the middle, with the station computer, the camera computer and the arm's computer cabled to it. The control panel's computer is cabled to the station computer instead. The three smart plugs and the lights board are on the router's Wi-Fi. By USB: the game controller, keyboard and mouse into the station computer; the cameras' USB hub into the camera computer, with the four corner cameras in the hub; and the arm's USB strip into the arm, with the wrist and overhead cameras, the flashlight board and the lidar in the strip.](network.svg)

In the manual: [Power and Network](https://orbital-reach.github.io/manual/hardware/power-and-network.html).
No passwords are written here: see [Passwords](#passwords).

### The Router

A **TP-Link Archer**, in the enclosure's lower level. It has **no
internet**, and nothing at the exhibit needs any.

| Setting | Value |
|---|---|
| Its address | `192.168.0.1`, mask `255.255.255.0` |
| Its settings page | `http://192.168.0.1`, from the station computer's browser |
| Handing out addresses (DHCP) | on |
| 2.4 GHz Wi-Fi | on, named **`arm-wireless`**, WPA2 |
| 5 GHz Wi-Fi, and the guest network | off |
| Address reservation | the lights board (`led-strips`) at `192.168.0.180` |

### Addresses

| Device | Address | Connected by |
|---|---|---|
| Station computer, router side | `192.168.0.220` and `192.168.50.220` | a network cable from its **USB network adapter** to the router |
| Station computer, panel side | `192.168.0.221` | a network cable from its **own network socket** to the control panel's computer |
| Control panel's computer | `192.168.0.73` | that cable, straight to the station computer: **not on the router** |
| Camera computer | `192.168.0.246` | a network cable to the router |
| The arm's computer (inside the arm) | `192.168.50.2` | a network cable to the router |
| Lights board | `192.168.0.180` | the router's Wi-Fi |
| Smart plugs 1 (CAMERAS), 2 (REAL ARM) and 3 (ROOM LIGHTS) | handed out by the router | the router's Wi-Fi |
| Flashlight board | none | USB, on the arm's USB strip |

**The two network cables into the station computer must not swap**: the
router's goes into the USB adapter, the control panel's into the
computer's own socket.

### Passwords

Every password (the computers', the router's, the Wi-Fi's, and the
GitHub and email accounts') is in the exhibit's password list, a private
repository: <https://github.com/orbital-reach/passwords>. Who can open it
is on the manual's
[GitHub Access](https://orbital-reach.github.io/manual/maintain/github-access.html) page; how to get back
into each thing without it, on
[Lost Passwords](https://orbital-reach.github.io/manual/fix/lost-passwords.html).
