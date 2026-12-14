# Orbital Reach Robot Arm: Archive

How the Orbital Reach robot arm exhibit was designed, wired and built:
drawings, CAD, build files, the team's guides, and the project's reports.

To run, look after or repair the exhibit, use the teachers' manual
instead: <https://orbital-reach.github.io/manual/>. The exhibit's programs are in
[orbital-reach/code](https://github.com/orbital-reach/code).

## Folders

| Folder | What is in it |
|---|---|
| [enclosure](enclosure/) | The enclosure the arm works in, and everything in it: its frame, walls, lid and floor, its power and lights, the camera mount on its roof, [the arm](enclosure/arm/), and the payloads and backdrop posters |
| [control-station](control-station/) | The student desk and everything on it: its cables, the game controller, and [the control panel](control-station/control-panel/) |
| [computers-and-network](computers-and-network/) | The three computers, and the network that joins them |
| [reports-and-logs](reports-and-logs/) | The final report, the purchase log, and a record of the project's use of AI |
| [future-ideas](future-ideas/) | Ideas for future projects, and for lessons with the exhibit |
| [miscellaneous-cad](miscellaneous-cad/) | Other CAD: small boxes, a plate, a floor mount and test prints |
| [to-remove](to-remove/) | Files waiting to be deleted |

## Drawings and Guides

Many of the wiring drawings here are copies of the manual's, and the
team's guides were written for teachers. **Where either differs from the
manual, go by the manual**: it is kept up to date. Each folder's README
links the manual page for each drawing and guide.

## Opening the Files

| Files | Open with |
|---|---|
| `.svg`, `.png`, `.jpg`, `.pdf` | a web browser |
| `.kicad_pro` and the other `.kicad_*` | KiCad 7 or newer |
| `.SLDPRT`, `.SLDASM`, `.SLDDRW` | SolidWorks. An assembly looks for its parts by name in its own folder: keep the folder together, and do not rename its files |
| `.STEP` | most CAD programs |
| `.STL`, `.3mf` | a 3D printer's slicer |
| `.dxf` | a laser cutter's software |
| `.docx`, `.xlsx`, `.pptx` | Word, Excel and PowerPoint, or LibreOffice |

## Adding Files

- Put the file in the folder of the part it is about, and add a line for
  it to the README that lists that folder.
- To update a file, upload the new one under the same name. The old one
  stays in the repository's history.
- **Up to 25 MB:** on GitHub's website, open the folder, then **Add
  file**, **Upload files**. **25 to 50 MB:** with git on a computer.
  **Over 50 MB, and every video:** in a zip file on the **Releases**
  page, named in the folder's README.
- This repository may be public: leave out photos of students' faces,
  grades, receipts, and anyone's phone number or address.
