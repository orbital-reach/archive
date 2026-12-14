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

The exhibit has two halves, each with a folder holding everything that is
part of it: the **enclosure** the arm works in, and the **control
station** the students fly it from. The computers and the network join the
two, and have a folder of their own. The rest is the project's records.
Each folder's README lists its files.

| Folder | What it holds |
|---|---|
| [enclosure](enclosure/) | The enclosure and everything in it: its frame, walls, lid and floor (drawings, CAD, the team's guide), its power and lights, the mount the cameras attach to on its roof, [the arm](enclosure/arm/) (its cords, its flashlight board, the plate on its end, the box its tools' electronics live in), and the payloads and backdrop posters |
| [control-station](control-station/) | The student desk and everything on it: its power and cables, the game controller, early designs of the desk, and [the control panel](control-station/control-panel/) (its electronics, its wooden box, the team's build and repair guides) |
| [computers-and-network](computers-and-network/) | The exhibit's three computers, each socket and its cord, and the network that joins them: each device's address and cable, the Wi-Fi's name, and where the passwords are kept |
| [reports-and-logs](reports-and-logs/) | The team's final report, the purchase log of every part bought, and a record of the project's use of AI |
| [future-ideas](future-ideas/) | A team member's ideas for future projects, and for lessons with the exhibit |
| [miscellaneous-cad](miscellaneous-cad/) | Miscellaneous CAD from a team member's course folder: small boxes, a plate, a floor mount and test prints |
| [to-remove](to-remove/) | Files to be taken out of the archive, kept there until then, each with why |

## Drawings

**Each drawing is kept once.** Where a drawing has an editable source (a
KiCad project, a SolidWorks drawing, a PowerPoint file), the source is
kept beside it, in the same folder; no second picture of the same drawing
is.

Most wiring and layout drawings are copies of the teachers' manual's.
**Where one differs from the manual, the manual is newer**: its drawings
are the ones kept up to date. Each folder's README says where each of its
drawings is kept up to date.

The drawings that open in a browser (`.svg`, `.png`, `.jpg`, `.pdf`) need
nothing installed. `.kicad_*` files open in KiCad 7 or newer;
`.SLDPRT`, `.SLDASM` and `.SLDDRW` in SolidWorks; `.STEP` in most CAD
programs. SolidWorks assemblies find their parts by file name, so every
CAD file keeps the name it was made with, and an assembly's parts are
kept in its folder.

## Guides

The team's guides for teachers, handed over on 2026-12-11, are each in the
folder of what they are about, and that folder's README gives each
guide's date: the date the guide gives itself, or, where it gives none,
the date its PDF was made. **The teachers' manual holds what in them is
still true**, kept up to date and checked against the exhibit as it is.
Where a guide and the manual differ, go by the manual.

Not kept here, because their makers publish them: the datasheets of the
camera, the lidar and the arm, and the camera maker's own 3D model of the
camera (`B0385.STEP`).

## Adding Files

- **Put each file in the folder of the part it is about**, and add a line
  for it to the README that lists that folder. Something in or on the
  enclosure goes in [enclosure](enclosure/); something at the student
  desk, in [control-station](control-station/).
- **Name each file by what it is, with no date**, such as
  `midterm-report.pdf`. When it was made or received goes in its README
  line, where that matters; git records when it was added. CAD files keep
  the names they were made with (above), in a folder of their own, and so
  do the files a team's guide names.
- **Never add a second copy of a drawing.** A newer version replaces the
  old file, under the same name: git keeps the old one in its history.
  The same drawing in another format, or a picture of a drawing already
  here, is not added beside it.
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
