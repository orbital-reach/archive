# Orbital Reach Robot Arm: archive

The design and build records of the Orbital Reach robot arm exhibit: how
each part of it was wired, laid out and built, the guides the team handed
over, and the project's own records. Files here are kept as they were
made, as a record.

**Nothing here is needed to run, look after or repair the exhibit.** That is
all in the teachers' manual: <https://orbital-reach.github.io/manual/>. The
exhibit's programs are in
[orbital-reach/code](https://github.com/orbital-reach/code).

## What Is in It

One folder for each part of the exhibit, holding everything about that
part: its drawings, its CAD, its build files and the team's guides to it.
Each folder's README lists its files.

| Folder | What it holds |
|---|---|
| [enclosure](enclosure/) | The enclosure the arm works in: its power from the wall, its lights, drawings of its frame, lid, floor and walls with its parts list, its SolidWorks model, and the team's guide to putting it together and taking it apart |
| [arm](arm/) | The robot arm: what plugs into it, the flashlight board on it, the 3D printed plate on its end with that plate's CAD, and a bench test of the magnet |
| [control-panel](control-panel/) | The control panel: its wiring, its schematic (and the builders' own drawings of it), its top, its wooden box (drawings, build files, CAD), the circuit board drawn for it, the team's build and repair guides, and early designs |
| [control-station](control-station/) | The student desk: its power, the cables into the station computer, the game controller, and early designs of the desk |
| [computers](computers/) | The exhibit's three computers, each socket and its cord |
| [network](network/) | The exhibit's network: each device's address and cable, the Wi-Fi's name, and where the passwords are kept |
| [payloads-and-backdrops](payloads-and-backdrops/) | What goes inside the enclosure: the team's guides to the payloads and to the backdrop posters, and its catalog of 3D printed models |
| [project](project/) | The project as a whole: the team's final report, its purchase log, a record of its use of AI, ideas for future projects and for lessons, and the rest of a team member's course folder |
| [to-remove](to-remove/) | Files to be taken out of the archive, kept there until then, each with why |

## Drawings

**Each drawing is kept once.** Where a drawing has an editable source (a
KiCad project, a SolidWorks drawing, a PowerPoint file), the source is
kept beside it, in the same folder; no second picture of the same drawing
is.

Most wiring and layout drawings are copies of the teachers' manual's,
each named with the date it was last changed there. **Where one differs
from the manual, the manual is newer**: its drawings are the ones kept up
to date. Each folder's README says where each of its drawings is kept up
to date.

The drawings that open in a browser (`.svg`, `.png`, `.jpg`, `.pdf`) need
nothing installed. `.kicad_*` files open in KiCad 7 or newer;
`.SLDPRT`, `.SLDASM` and `.SLDDRW` in SolidWorks; `.STEP` in most CAD
programs. SolidWorks assemblies find their parts by file name, so every
CAD file keeps the name it was made with, and an assembly's parts are
kept in its folder.

## Guides

The team's guides for teachers, handed over on 2026-12-11, are each in the
folder of what they are about. Each guide's file name starts with the date
the guide gives itself, or, where it gives none, the date its PDF was
made. **The teachers' manual holds what in them is still true**, kept up
to date and checked against the exhibit as it is. Where a guide and the
manual differ, go by the manual.

Not kept here, because their makers publish them: the datasheets of the
camera, the lidar and the arm, and the camera maker's own 3D model of the
camera (`B0385.STEP`).

## Adding Files

- **Put each file in the folder of the part it is about**, and add a line
  for it to that folder's README. A file about the whole project goes in
  [project](project/).
- **Name each file with its date first**, then what it is, so the list
  sorts by date: `2026-10-15-midterm-report.pdf`. CAD files keep the
  names they were made with (above), in a folder of their own.
- **Never add a second copy of a drawing.** A newer version replaces the
  old file, under its new date: git keeps the old one in its history. The
  same drawing in another format, or a picture of a drawing already here,
  is not added beside it.
- **Up to 25 MB:** on GitHub's website, open the folder, then **Add file**,
  **Upload files**.
- **25 MB to 50 MB:** with git on a computer. GitHub's website refuses
  files this big.
- **Over 50 MB, and every video:** in a zip file on the **Releases** page
  (**Releases**, **Draft a new release**; up to 2 GB a file). Then add its
  name to the README of the folder it belongs to. Git keeps every file it
  is given for good, so large files in folders make the repository slow
  to download.
- **Photos** go in the folder of what they show.
- **Check each file before adding it:** this repository may be made public.
  Leave out photos showing students' faces, grades and instructors'
  comments, receipts, and anyone's phone number or address.
