# AI Usage Record

**Project:** the Orbital Reach robot arm exhibit
**Period covered:** 2026-09-06, the first commit, to 2026-12-09
**Drafted:** 2026-12-09 by Claude Code, at the team's request, from the
project's git history and records. "How This Record Was Made", at the end,
says how.

## Summary

The team's AI tool was **Claude Code**, Anthropic's AI coding assistant,
run inside VS Code. Claude Code works as an agent. It reads and edits files
and runs commands (builds, tests, the simulator, and scripts that talk to
the hardware) on the computer it runs on. A team member directs it and
approves what it does. ChatGPT was used once, for a second opinion on the
control panel's circuit board.

- **How much.** 855 of the 933 commits in the code repository (92%) credit
  Claude as a co-author. So do 77 of the 91 commits in the teachers' manual;
  the other 14 are merges.
- **What the AI did.** It wrote most of the software and its tests. It
  measured and diagnosed the real arm and the simulator, and drafted the
  design decisions, the project documents and the teachers' manual. It also
  helped with git and GitHub, and explained the system to prepare for the
  final presentation.
- **What the team did.** The team set the goals and requirements. It
  designed, built and wired all the hardware. It tested on the real exhibit
  and reported what it saw. From October, it approved in writing each run
  in which the AI moved the real arm. It reviewed and directed the
  documents, and pushed every change to GitHub.

"Work Log, Day by Day", below, lists what was done on each day of the
project.

## Tools and Models

| Tool | Where and when | What for |
|---|---|---|
| Claude Code | The development laptop (Windows, with Ubuntu under WSL2), 2026-09 to 2026-12 | Most development, the simulator, the documents and the manual |
| Claude Code | The exhibit's station computer | Work on the exhibit itself, with the real arm, cameras and control panel attached |
| ChatGPT (the free model) | Once, 2026-10-27 | A second-opinion review of the control panel's circuit board design (see that day in the work log) |

Each commit's co-author line names the Claude model in use when the commit
was made. In the code repository:

| Model | Commits | First and last |
|---|---|---|
| Claude Opus 5.5 | 777 | 2026-09-28 to 2026-12-09 |
| Claude Opus 5 | 66 | 2026-09-10 to 2026-10-01 |
| Claude Fable 5.2 | 6 | 2026-11-12 to 2026-11-13 |
| Claude Fable 5 | 3 | 2026-11-16 |
| Claude Sonnet 5, Sonnet 5.5, Haiku 5.5 | 1 each | between 2026-09-10 and 2026-10-28 |

All the AI-credited commits in the manual name Claude Opus 5.5.

Commits per month in the code repository:

| Month | All commits | Crediting Claude |
|---|---|---|
| September 2026 | 149 | 108 |
| October 2026 | 394 | 388 |
| November 2026 | 273 | 256 |
| December 2026 (to the 9th) | 117 | 103 |

## How the Work Was Divided

### What the Team Did

- Wrote the project brief and requirements at the start: the goals, the
  teleop-first plan and the constraints. They are at the top of `CLAUDE.md`
  in the code repository, first committed on 2026-09-09. The team also set
  priorities throughout.
- Designed, built and wired the hardware: the enclosure, the 3D-printed arm
  end and gripper scoops, the control panel and its circuit board, the
  lighting and the power. Teammates' CAD, and the control panel's own
  scripts on its Raspberry Pi, are their own work.
- Tested on the real exhibit and reported what they saw. Several of the
  AI's claims were corrected this way (see "Mistakes the AI Made").
- From October, approved in writing each run in which the AI moved the
  real arm, before it started (see "How the AI's Work Was Checked").
- Drove the arm through each round of servo tuning and chose which
  settings to keep.
- Reviewed the documents and the manual, and directed their wording, order
  and audience. On 2026-12-05, for example, the team asked for plainer
  titles, for nothing that only people at the school would understand, and
  for sections ordered by need.
- Pushed every change to GitHub. The AI was allowed to commit on the
  computer, never to push.

### What Claude Code Did

- Wrote most of the code. That is ten ROS 2 packages (arm model, simulation,
  teleoperation, hardware drivers, lidar, vision, the student GUI and their
  launch files), firmware in four folders for the exhibit's ESP32 boards,
  and setup and test scripts.
- Wrote about 200 test files, and ran the tests before committing.
- Measured the simulator and the real hardware through scripts: the arm's
  timing, the gripper's delay, the cameras' frame rates, the network. It did
  anything that moved the real arm only with the team's written approval.
- Diagnosed failures, and wrote down each cause so that later sessions
  would not have to find it again.
- Proposed design choices and wrote them into the decision log
  (`docs/station-decisions.md` in the code repository): 87 decisions,
  D-001 to D-087, each with its reasoning and what evidence would overturn
  it. 202 of the 212 commits to that file credit Claude. The team accepted,
  changed or overrode the proposals, and many entries quote what the team
  asked for.
- Wrote the project documents (40 Markdown files in `docs/`) and the
  teachers' manual.
- Helped with git and GitHub: commits, merges, and the move from Georgia
  Tech's GitHub to the orbital-reach organization on 2026-12-08.
- Explained the system for the final presentation (2026-12-01 and
  2026-12-02): the software's layers, the network, and why the design was
  chosen.

## How the AI's Work Was Checked

These rules are written in `CLAUDE.md`, the instructions file that every
Claude Code session in the code repository reads first. Several were added
after something went wrong, and the dates are in the next section.

- **The AI may commit but never push.** Pushing to GitHub was the team's,
  because only the team knew what was on each computer.
- **Nothing moves the real arm without written approval.** Before any run,
  the AI writes out what will move, how far, how fast and for how long. A
  team member pastes it back as a message, confirming that the arm is free
  and that they are watching. This followed the 2026-10-02 incident below.
- **Every change to the arm's servo settings is logged before it is made**,
  with how to undo it, in an undo table in `docs/mycobot-hardware.md`.
- **A number is measured or marked as a guess.** Any figure written into a
  document carries the date it was measured, or the word ESTIMATED.
- **Every document carries a status banner** saying whether it is measured
  (EMPIRICAL) or planned but untested (FORWARD-LOOKING INTENT).
- **An edit is checked before it is committed**, in a separate step, so that
  a commit message cannot describe a change that never happened.
- **Automated tests** (about 200 test files) run before a change is
  committed. A bug that was found often got a new test that catches it,
  such as the one in the last row of the next table.
- **A list of the AI's repeated mistakes** is kept in `CLAUDE.md`, with
  dates, so that new sessions read it before they start. By December it had
  dozens of entries.
- **From 2026-11-22, each AI session worked on its own branch**, and was
  merged and tested at the end. This was the team's request, after parallel
  sessions spent time coordinating with each other.
- **The team tested by hand** on the real exhibit, and its reports often
  overruled what the AI had concluded.
- **Another AI's advice was checked before use.** Each finding of the
  ChatGPT circuit board review was checked against the board's netlist
  first (2026-10-27).

## Mistakes the AI Made, and What Changed

A sample, from the project's own records (`CLAUDE.md` and
`docs/mycobot-hardware.md` in the code repository):

| Date | What the AI got wrong | How it was found | What changed |
|---|---|---|---|
| 2026-09-30 | Estimated the arm's control loop at about 25 Hz with a 40 ms round trip, and a second estimate gave 80 to 90 Hz end to end | Measured: 102.6 Hz and 8.8 to 10.7 ms for the first, and 55.6 Hz for the second, which exposed a hard 50 Hz ceiling on the control path | Numbers must be measured or marked ESTIMATED |
| 2026-09-30 | Two commits (`792d9f0`, `dad2301`) described edits that had failed and were never made | The edit script failed, but the commit ran in the same command | Edit, check, then commit in a separate step |
| 2026-09-30 | Documented a relay script as writing nothing to the arm's computer, while the vendor's logging inside it was adding to a log file there | Found by checking which files the running program had open | Check the machine before saying what a program does to it |
| 2026-10-02 | A session started moving the real arm (for 24 s) two minutes after announcing it to another AI session, with no reply, while a team member stood at the arm about to work on it | The other session's "please don't drive the arm" arrived during the run. The moves were small and slow, which was luck | Written approval from the team before any run in which the AI moves the arm |
| 2026-10-08 | Told the operator that the tool "points roughly upward", from joint angles added up in its head, and stopped an approved test | The operator, looking at the arm, saw it was level. The kinematics model put it 1° from level | The arm's pose is worked out from the kinematics model |
| 2026-10-13 | Reported that the gripper responds within 0.04 s, which was when a status flag changed | The operator still saw a delay. Measuring the jaws themselves showed no motion for 0.13 to 0.2 s after each command | Measure what the person sees, not a status flag |
| 2026-10-30 | Told the operator that no log survived from a run where the real arm jittered | A search cut short had hidden it. The log was found the next day | A search proves something is absent only if it was complete |
| 2026-11-02 | A file-writing method dropped the permission that lets two scripts run, and the simulator kept failing to start and retrying | The team noticed the GUI lagging | A test now checks that every installed program can be run |

## Work Log, Day by Day

What was done on each day of the project, from the commit messages of the
three repositories: the code, the teachers' manual and this archive. The
counts after each date are that day's commits (merges not counted) and how
many of them credit Claude. "(team)" marks work that a team member
committed without Claude, from October on. A few items that left no commit, such as preparing for the
presentation, come from the Claude Code session logs. The decision numbers
(D-001 and on) are the decision log's, listed in the appendix.

### 2026-09-06 to 09-22: First Arm in Simulation, and the Student GUI Planned

**2026-09-06** · 9 commits, 0 crediting Claude
- The repository created and the git connection tested.
- The ROS 2 workspace laid out, with a script to install its dependencies.
- The first launch file, 3D view (RViz) and model (URDF) of a test arm.

**2026-09-07** · 2 commits, 0 crediting Claude
- Launch file with the arm's controller settings; the 3D view improved.

**2026-09-08** · 4 commits, 0 crediting Claude
- Keyboard control of the arm (teleoperation).
- MoveIt motion-planning configuration and a mode manager.
- Joint limits and kinematics settings.

**2026-09-09** · 1 commit, 0 crediting Claude
- Teleoperation reorganized and the arm's starting positions improved.
- The project brief (`CLAUDE.md`) first committed.

**2026-09-10** · 7 commits, 5 crediting Claude (the first)
- The Gazebo simulator: the model's physics fixed and checked by
  experiment, a simulator that runs without a screen, and a see-through
  enclosure.
- The arm checked to stop at the enclosure's wall.
- Launch file fixes; keyboard control improved.

**2026-09-11** · 1 commit, 0 crediting Claude
- Joint editing (moving one joint at a time), with tests.

**2026-09-15** · 2 commits, 0 crediting Claude
- A head-relative control mode (HEAD), with tests.
- A flexible gripper and its controls, with tests.

**2026-09-17** · 3 commits, 0 crediting Claude
- Markers for objects in the scene.
- A launch for the real robot without the simulator.
- The student GUI's first design decisions: a desktop app, not a web page,
  in PyQt5, with the real 3D view for the arm (D-001 to D-010).

**2026-09-19** · 3 commits, 0 crediting Claude
- Setup scripts and the GUI's roadmap.
- The GUI to run on the exhibit's own computer, not the development laptop
  (D-011).
- Camera launch files reorganized.

**2026-09-20** · 3 commits, 0 crediting Claude
- Tests for missions, packaging, student logs and the supervisor.
- The ARM VIEW drawer, which slides in and out.
- Decisions on the arm view, refused moves and deleting (D-012 to D-014).

**2026-09-22** · 1 commit, 0 crediting Claude
- The station computer changed from a Raspberry Pi 4 to an x86
  mini-desktop after the 3D view froze the Pi, and the Pi became the camera
  computer (D-015, D-016).

### 2026-09-28 to 10-02: Cameras, and the First Link to the Real Arm

**2026-09-28** · 6 commits, 4 crediting Claude
- The GUI closes cleanly from Ctrl+C or a closed terminal.
- The desktop icon joins the right ROS network.
- A network profile so the two computers talk over the wired switch.

**2026-09-29** · 37 commits, 32 crediting Claude
- Cameras end to end: the camera Pi's USB cameras streamed as MJPEG
  (D-017), a 22-minute soak test, and the cameras starting at boot and
  restarting when they fail.
- Simulated fixed cameras and the wrist camera.
- The real 3D view embedded in the GUI (D-018).
- A RESTART CAMERAS button; timestamps in the mission log.
- An ESP32 board to wake the camera Pi, with its firmware, and pinout
  references.
- The camera Pi's crashes traced to VS Code's remote connection.

**2026-09-30** · 38 commits, 36 crediting Claude
- First connection to the myCobot 280 arm: a read-only probe, and a relay
  to the arm's computer that writes nothing there.
- The arm's link measured, four times faster than assumed; one joint moved
  a little, slowly, and timed; jogging from the keyboard.
- The real arm's joint angles reach ROS for the first time.
- Simulated camera views in the GUI (D-019); the arm driver's design
  (D-020).

**2026-10-01** · 35 commits, 35 crediting Claude
- ROS commands the real arm: the driver's command half, with a limit on
  how fast commands can change.
- Bugs found and fixed: a lunge at startup, reads starving the commands
  (2-8 per second, raised to 22), lag and freezes, and a stop signal being
  lost.
- A replacement relay that stops the vendor's relay losing half the arm's
  replies.
- Joint speeds measured; the desktop icon can drive the real arm (D-021).

**2026-10-02** · 16 commits, 16 crediting Claude
- A bench tool on the arm's own desktop, and a timed drive through the
  real GUI.
- The controller's "shudder" found and fixed.
- Each joint checked against the 3D view; a fake arm to rehearse scripts
  on; the servos' settings read.

### 2026-10-07 to 10-16: The Real Arm Tuned, and the Station's Features

**2026-10-07** · 13 commits, 13 crediting Claude
- Why the arm jitters: the servo bus watched during motion, a sawtooth in
  the commands fixed, and a lead added to get past the servos' stiction.
- Every joint timed; Slow, Normal and Fast speeds (D-022).
- A recorder for the operator's drives; the written approval rule for arm
  runs.

**2026-10-08** · 32 commits, 32 crediting Claude
- Servo tuning on joints 1 to 3: each change logged with its undo before
  it was made, then driven by the operator, and kept or undone at their
  preference.
- The motion solver's tolerance found to make steps uneven, and tightened.

**2026-10-11** · 4 commits, 4 crediting Claude
- The camera Pi restarted by a smart plug instead of the ESP32 (D-023).
- The arm on a smart plug: clean shutdown and the delay after a cold boot,
  measured.
- HOME set to the arm's ready pose.

**2026-10-12** · 55 commits, 54 crediting Claude
- PARK; TURN ARM ON and OFF (D-024); SHUT DOWN (D-025); the icon switches
  the arm and camera Pi on (D-026).
- A Logitech F310 gamepad drives the on-screen controls (D-027).
- Flying the on-screen arm while the real one waits (D-028).
- The flexible gripper on the real arm, and notes from its tests (team).
- A driver for the RPLIDAR C1 lidar, its view and its point cloud (D-029).
- LED strip firmware (DMX from an ESP32), and the lights node with mission
  lighting (D-030).

**2026-10-13** · 66 commits, 66 crediting Claude
- A choice of tool on the arm (D-031), and a PIN for adults' actions
  (D-032).
- Sound: music per mission and a natural voice reading each page (D-033).
- A finished mission calls the teacher, with a Lunar Lander game while the
  students wait (D-034); a rest pose (D-035).
- Collision detection from the servos' replies, with a red notice and a
  halt on a hard hit (D-036); then off by default, the operator's decision.
- A starfield behind the arm view.
- The gripper's delay measured on the jaws and cut.
- An electromagnet tool, controlled through the arm's computer (D-037).

**2026-10-14** · 4 commits, 4 crediting Claude
- The magnet in the TOOL dropdown; write-ups of the gripper and magnet
  work.

**2026-10-15** · 30 commits, 30 crediting Claude
- A welcome page with the ORBITAL REACH logo.
- Missions can bring their own simulated scene: Block Tower Training
  (D-038).
- The station opens on the on-screen arm (D-039).
- The physical control panel planned (D-040).
- Point the head as the starting mode (D-041), and heading locks (Stay
  upright, Point down, Free aim).
- Three decorated space missions.
- Git rules for several AI sessions in one checkout.

**2026-10-16** · 2 commits, 2 crediting Claude
- A gripper fix: a command answered on a retry no longer switches it off.

### 2026-10-20 to 10-31: Tags, the Control Panel, Block Coding, Assisted Mode

**2026-10-20** · 15 commits, 15 crediting Claude
- Printed tags that the cameras find and place (D-042).
- The on-screen controls laid out like a game controller.
- A servo bus outage traced to a gripper wire out of its socket.
- Camera tiles all the same size.
- SWITCH TO SIMULATION and SWITCH TO REAL ARM; TURN ARM OFF where the arm
  is, with a warning (D-043).
- SET HOME and GO HOME in an ARM POSES menu (D-044).

**2026-10-22** · 8 commits, 8 crediting Claude
- A tool to show one camera on the camera Pi's own monitor.
- SWITCH TO SIMULATION leaves the real arm where it is, with the PIN
  (D-045); a GO HOME button.

**2026-10-23** · 7 commits, 6 crediting Claude
- The log names a device that is not answering (D-046).
- Flipping a camera tile (team).
- The physical control panel's inputs measured, and its Pi feeding the GUI
  as a gamepad (D-047); the knob turns the gripper.

**2026-10-24** · 18 commits, 18 crediting Claude
- Control panel buttons reassigned.
- The station starts the panel's program over SSH (D-048).
- A demo laptop with a direct cable to the panel, set up and tried.
- The panel's lights, 7-segment displays and key switch planned.

**2026-10-25** · 8 commits, 8 crediting Claude
- The panel's lights, displays and key switch decided (D-049).
- The panel's circuit board in KiCad: the first full schematic, its review
  and fixes, and the rules of the Hive makerspace, where it was to be
  milled.

**2026-10-26** · 19 commits, 18 crediting Claude
- The board's layout: automatic routing runs (Freerouting), a fully routed
  board that passes KiCad's design rules check, the Hive's manufacturing
  files, a 1:1 print and a review packet. One commit by the team.

**2026-10-27** · 13 commits, 12 crediting Claude
- A second opinion from ChatGPT: the team gave it the review packet and
  pasted its answer back. Claude Code checked each finding against the
  board's netlist. Its netlist quotes were right; one finding was false,
  one would have undone a deliberate choice, and none changed the board.
- The milling machine's software crashed on the board's files: test files
  narrowed it to hole sizes, and every hole was set to a size the Hive has
  a drill bit for.
- Manufacturing files for review (team).

**2026-10-28** · 17 commits, 15 crediting Claude
- Block coding: TurboWarp (offline Scratch) tested, then flying the
  on-screen arm, with the arm in 3D on its stage (D-050).
- The arm vendor's gamepad script (team), compared on the real arm; the
  factory servo settings kept.
- A fourth speed, Fastest.
- A dropped camera is retried on its own.
- Old manufacturing files removed (team).
- Also: whether the arm had ever been calibrated, and whether it needed to
  be.

**2026-10-29** · 38 commits, 38 crediting Claude
- Block code changes the simulated world: lights, sky, landscapes, a
  numbered grid, and things to add per mission (moon rocks, satellites,
  astronauts).
- SHUT DOWN is never greyed out (D-051).
- Lens calibrations for the overhead and arm cameras.
- Printed tags on the camera tiles that open a card for their object
  (D-052).
- Assisted mode begins: a topic of where objects are, waypoints followed
  with the stick, a PATH list, right-click waypoints, and missions that
  bring their own (D-053).

**2026-10-30** · 10 commits, 10 crediting Claude
- Assisted mode: MOVE TO, Follow a path's controls, and placing a tag on
  its 3D model.
- Five more space missions.
- LED strips 5 to 8 on a second decoder; lighting between missions.

**2026-10-31** · 14 commits, 14 crediting Claude
- The cameras window follows the arm being flown.
- Lidar scanning modes, a simulated lidar and a LIDAR side in the cameras
  window (D-054).
- A Power Switches icon for the smart plugs (D-055).

### 2026-11-02 to 11-13: Sensors, Sounds and Station Lite

**2026-11-02** · 27 commits, 27 crediting Claude
- The lidar's beams drawn in the arm view; its new mount; the simulated
  lidar's noise matched to the real one.
- A flashlight on the arm, on its own ESP32, with a brightness slider
  (D-056).
- SWITCH greyed out with the reason.
- Block code changes the on-screen arm's tool, and the simulated magnet
  picks up blocks (D-057).

**2026-11-05** · 17 commits, 17 crediting Claude
- Four corner cameras.
- The magnet moved onto the flashlight's ESP32 (D-058).
- The gripper as OPEN and CLOSE buttons, whatever the tool (D-059).
- The station's sound on the control panel's speakers too (D-060).
- A Simulation missions tab; the lidar's cloud starts paused.

**2026-11-06** · 9 commits, 9 crediting Claude
- The enclosure door's switch (D-061).
- Sounds on tagged objects (D-062).
- The adaptive gripper as a fifth tool (D-063).
- A radar of seen objects and a sound finder (D-064).

**2026-11-07** · 4 commits, 4 crediting Claude
- The lidar moved to the arm's own computer.
- A vibration sensor, shown as an ARM SHAKE view (D-065).

**2026-11-09** · 1 commit, 1 crediting Claude
- Setting a new PIN by typing it twice.

**2026-11-10** · 16 commits, 16 crediting Claude
- The real enclosure's size, and a radar that shows all of it.
- SIMULATION greyed out while the real arm is flown.
- The vibration sensor recorded at 10 kHz.
- Collision detection back on, by joint angle (D-066).
- A BNO055 motion sensor (D-067).
- Assisted mode fixes on the real arm.

**2026-11-11** · 36 commits, 36 crediting Claude
- Joint 1's false collision alarms fixed; a switch for the stop on a hard
  hit.
- A song for each mission's finished page; a Volume slider.
- The tool rests before the arm parks.
- The mission list's messages close and time out.
- A pass over the names of the controls.
- Block code's "say" block limited to the station's phrases (D-068).
- Motion sensor experiments for collision detection.
- Labels in the arm view fixed.

**2026-11-12** · 10 commits, 9 crediting Claude
- Station Lite designed: the station on school laptops, all simulated
  (D-069), with a stand-in for its kinematics library.
- Fixed cameras' places from anchor tags (D-070); corner camera location
  work (team).
- The landing game named Exploration Descent; a Custom missions tab.

**2026-11-13** · 3 commits, 3 crediting Claude
- Station Lite: teleoperation without ROS.
- The overhead camera at its own resolution.

### 2026-11-16 to 11-24: Cameras on the Arm, Startup Switches, SCREEN MODE

**2026-11-16** · 14 commits, 14 crediting Claude
- The corner cameras at a size that fits four on one USB connection; six
  cameras measured at once.
- A window on each of two monitors.
- The overhead and wrist cameras relayed from the arm's computer (D-071).
- Cameras drawn at up to 15 frames a second; tag detection at 4.

**2026-11-18** · 24 commits, 24 crediting Claude; manual: 6, all crediting Claude
- The control panel's startup switches 1 to 6 and lights A to J, and its Pi
  waking the station computer (D-072).
- The enclosure's ceiling height; music muting.
- A corner camera pans an object's sound (D-073), and fixed cameras learn
  their place from the arm camera (D-074).
- Assisted mode looks for things only a fixed camera has seen (D-075).
- A new path into HOME: up, across, then down (D-076).
- Manual: the teachers' manual started and published on GitHub Pages, with
  pages for operating, fixing and the hardware, and an offline copy.

**2026-11-19** · 3 commits, 3 crediting Claude
- Opening with six cameras at once.

**2026-11-20** · 9 commits, 9 crediting Claude
- A second camera Pi set up (D-077; retired 2026-12-08).
- The 15-a-second camera cap fixed; an arm resting past a joint limit can
  connect; a lidar startup fix.

**2026-11-21** · 7 commits, 7 crediting Claude
- The rewired control panel measured.
- The LIDAR side keeps only its slice, and the point cloud forgets old
  sweeps (D-078).

**2026-11-22** · 24 commits, 24 crediting Claude; manual: 9, all crediting Claude
- Station Lite steps 1 to 4: the GUI without ROS, the simulation without a
  graphics card, one laptop-sized window, the keyboard, sound, and Windows.
- SCREEN MODE: control panel switch 6 freezes the arm and drives the
  screen (D-079).
- The gripper's buttons light while it moves; a warning while the arm
  moves by itself.
- From today, each AI session works on its own branch.
- Manual: music and sound, missions, block coding, the landing game, power
  switches, changing the tool, the lidar, the ready-made missions, the
  software, and a page for students.

**2026-11-23** · 2 commits, 1 crediting Claude
- Station Lite packaged as one folder.
- Control panel testing (team).

**2026-11-24** · 3 commits, 3 crediting Claude
- The mode list asks for the PIN.
- A power cut noticed and reported, with RESTART EVERYTHING (D-080).

### 2026-11-28 to 12-02: The Arm's Printed End, the Panel's New Pi, the Presentation

**2026-11-28** · 2 commits, 2 crediting Claude
- The team's 3D-printed arm end added to the arm's model from their CAD,
  and to the simulator.
- Changes to Station Lite asked for (built 2026-11-30).

**2026-11-30** · 22 commits, 22 crediting Claude
- Station Lite: one arm view, the keys listed, block coding, no walls.
- The corner cameras' slow pictures traced to the kernel's memory for
  network fragments, and fixed.
- The team's SolidWorks files committed.
- The enclosure door holds the real arm; the real floor height.
- The desktop icon rebuilds the code when it has changed (D-081).
- SET HOME anywhere; the arm kept from hitting itself.
- A smart plug that reports the wrong state is corrected (D-082).

**2026-12-01** · 43 commits, 43 crediting Claude; manual: 6, all crediting Claude
- The enclosure and control station written up as the team described
  them.
- A script to set up a replacement arm; drawings of the arm's printed end.
- The control panel moved to a Raspberry Pi 3 B+: its inputs measured
  again, switch 1 waking the station computer, and fixes to SCREEN MODE,
  Volume and the flashlight slider.
- The team's 3D model catalog, and its "half digger" scoops in place of
  the flexible gripper's fingers.
- The TOOL dropdown without the real arm (D-083); switches that end where
  they are left, however they are flipped (D-084).
- Manual: a page for each printed part from the team's files, replacing
  the arm, and a guide to editing the manual.
- Presentation preparation: the software's layout and its ROS 2 layers.

**2026-12-02** · 10 commits, 10 crediting Claude
- Switch 1 brings up the screens and a loading screen, switch 2 the GUI
  (D-085); switch 6 off is SCREEN MODE.
- The control panel's keeper program and loading screen fixed.
- Presentation preparation: the network, why the design was chosen, and
  what someone on the exhibit's network could reach.

### 2026-12-03 to 12-09: The Teachers' Manual, Replacement Plans, the Handover

**2026-12-03** · 2 commits, 2 crediting Claude
- The router cabled to the station computer for a while.
- A lidar fault reported on the real arm, and its possible causes.

**2026-12-04** · 16 commits, 16 crediting Claude
- Lidar scanning turns joint 6 clear of the camera plate, and a lost lidar
  is logged.
- The arm's self-collision shapes refined.
- The grippers renamed Digger and Gripper.
- The control panel after a solder repair: switches and lights on their
  new pins, its three 7-segment displays (time, mission, speed), Help in
  SCREEN MODE, and the sticks swapped.
- The computer's volume at full when the station starts.

**2026-12-05** · 5 commits, 5 crediting Claude; manual: 27, all crediting Claude
- A picture for every step of the ten simulated missions.
- The control panel's printed names; help boxes use the manual's new
  titles.
- Manual: the control panel, part by part; commands anyone can paste;
  numbered, folding sections; plain words and a glossary; short titles; an
  offline copy; sections ordered by need; a Room Lighting page like Music
  and Sound; marked-up screenshots; the team's list of known problems;
  Troubleshooting and Maintenance split.

**2026-12-06** · manual: 2, all crediting Claude
- Manual: wiring diagrams (power and network, the control panel, the room
  lights, the flashlight board), and the control panel's schematic redrawn
  in KiCad.

**2026-12-07** · 4 commits, 4 crediting Claude; manual: 1, crediting Claude
- The arm view fixed on the development laptop.
- A QR code page for the manual; the manual as one PDF.
- The camera computer keeps its own fixed address (D-086).
- The video system's specifications explained.

**2026-12-08** · 23 commits, 23 crediting Claude; manual: 16, all crediting Claude
- Setup programs for a replacement camera computer, station computer (from
  a locked kit, D-087), control panel computer, smart plug and ESP32 board.
- The move off Georgia Tech's GitHub to the orbital-reach organization,
  done on the station computer.
- Passwords kept in a private repository; the second camera Pi retired.
- Manual: a replacement page for each computer, daily startup, teachers'
  questions, troubleshooting (no sound, the emergency stop, the router
  starting up), getting help without the team, and GitHub access.
- What the control panel's Pi does when it is unplugged or switched off.

**2026-12-09** · 7 commits, 7 crediting Claude; manual: 9, all crediting Claude; archive: its first commits, all crediting Claude
- The password list's template: the organization's GitHub account and
  two-factor login with Duo Mobile.
- Updating the station's code over a phone hotspot.
- Manual: terms defined, first checks for a station that will not start,
  drawings and descriptions in place of photos, student handouts, and the
  game controller drawn.
- This archive started: its folders, the wiring and layout drawings, the
  network's record, and this AI usage record.

## Where to Find More

All in the code repository (`github.com/orbital-reach/code`) unless named:

- `git log --grep "Co-Authored-By: Claude"` lists the commits that credit
  Claude, each with a message saying what changed and why.
- `docs/station-decisions.md`: every design decision, with its date,
  reasoning and the alternatives that were turned down.
- `docs/station-roadmap.md`: the plan, with an "Evidence" block (the command
  run and its output) for each finished step.
- `CLAUDE.md`: the instructions given to the AI, and its dated list of
  repeated mistakes.
- `docs/control-panel-pcb.md`, "A second opinion": the ChatGPT review,
  finding by finding.
- The teachers' manual (`github.com/orbital-reach/manual`): `git log` in the
  same way.

## How This Record Was Made

Claude Code drafted this record on 2026-12-09 from these sources:

- **The work log:** every commit message in the code, manual and archive
  repositories, grouped by the day it was made and summarized.
- **Commit counts:** `git log`, counting the commits whose message contains
  a `Co-Authored-By: Claude` line, by day, month and model. The work log's
  counts leave out merges; the totals at the top include them.
- **Decision dates:** the date each `### D-0nn` heading was first committed
  to `docs/station-decisions.md` (`git log -S`).
- **Work that left no commit** (the presentation preparation, explanations,
  and diagnosing reported faults): the Claude Code session logs on the
  development laptop.
- **Mistakes:** the dated entries in `CLAUDE.md` and
  `docs/mycobot-hardware.md`, which were written when each mistake was
  found.
- **The ChatGPT review:** `docs/control-panel-pcb.md`, "A second opinion".

## Appendix: Every Decision, by Date

The date each decision was first committed to the log. The titles are the
log's own, except that D-086 leaves out a network address.

| Date | Decision |
|---|---|
| 2026-09-17 | D-001 · The station is a native desktop app, not a web UI |
| 2026-09-17 | D-002 · PyQt5, installed from apt |
| 2026-09-17 | D-003 · No `arm_interfaces` package — yet |
| 2026-09-17 | D-004 · The arm view embeds the real `rviz2` |
| 2026-09-17 | D-005 · Video transport is deferred behind an abstraction |
| 2026-09-17 | D-006 · The Arduino bridge lives in `arm_teleop` |
| 2026-09-17 | D-007 · Teacher content lives outside the workspace |
| 2026-09-17 | D-008 · The keyboard map stays hardcoded; the `/joy` contract becomes data |
| 2026-09-17 | D-009 · The multi-camera launch file is Python, not XML |
| 2026-09-17 | D-010 · Mode is set by topic, not by service |
| 2026-09-19 | D-011 · The station runs on the control Pi, not the dev machine |
| 2026-09-20 | D-012 · The RViz embed is deferred; the arm view stays a placeholder |
| 2026-09-20 | D-013 · A refused move is an `arm` finding, not a subsystem of its own |
| 2026-09-20 | D-014 · Delete is immediate and undoable, not confirmed |
| 2026-09-22 | D-015 · The station host is an x86 mini-desktop, not the Pi 4 |
| 2026-09-22 | D-016 · Cameras hang off a separate board, passing MJPEG through untouched |
| 2026-09-29 | D-017 · The station decodes JPEG, and the wire format is a per-camera field |
| 2026-09-29 | D-018 · The arm view is the real RViz again, started by the station |
| 2026-09-30 | D-019 · Simulation views are their own cameras, behind a switch, from a twin |
| 2026-09-30 | D-020 · The arm driver is a topic-based plugin with its own bridge process, not an in-loop C++ interface |
| 2026-10-01 | D-021 · The station starts the arm's relay itself, and which arm is per machine |
| 2026-10-07 | D-022 · Speed is three absolute `/joy` buttons, and Fast is the whole measured ceiling |
| 2026-10-11 | D-023 · The camera Pi is restarted by a Matter smart plug, not the ESP32 |
| 2026-10-12 | D-024 · The station turns the real arm on and off, parking it first |
| 2026-10-12 | D-025 · SHUT DOWN turns the arm and the cameras off, then closes the station |
| 2026-10-12 | D-026 · The icon switches the arm and the camera Pi on as it is clicked |
| 2026-10-12 | D-027 · A gamepad drives the on-screen panel, never `/joy` itself |
| 2026-10-12 | D-028 · The arm on the screen while the real one stays on, parked |
| 2026-10-12 | D-029 · The lidar's views are cameras that a node draws |
| 2026-10-12 | D-030 · Room lighting: an `arm_interfaces` scene, a `lights` node, blinking on the ESP32 |
| 2026-10-13 | D-031 · The tool on the flange is a choice in the station, remembered |
| 2026-10-13 | D-032 · A PIN guards grown-ups' actions |
| 2026-10-13 | D-033 · Sound: a `sound` node owns the speakers; music per mission, LISTEN per page |
| 2026-10-13 | D-034 · A finished mission calls the teacher; Lunar Lander while the students wait |
| 2026-10-13 | D-035 · SET REST POSE and GO TO REST POSE in the ARM VIEW |
| 2026-10-13 | D-036 · The arm says when it hits something: a red notice, and a halt when hard |
| 2026-10-13 | D-037 · An electromagnet end effector: on/off from the gripper's own controls, through the Jetson's USB |
| 2026-10-15 | D-038 · A mission can bring its own simulation scene: block stacking first |
| 2026-10-15 | D-039 · The station opens on the arm on the screen; the real arm waits for USE THE REAL ARM |
| 2026-10-15 | D-040 · A physical control panel: a dumb panel, its own driver node, and the gamepad's route to the arm |
| 2026-10-15 | D-041 · Point the head is the mode the arm starts in; Fly the hand is retired for now |
| 2026-10-20 | D-042 · Printed tags name and locate the enclosure's objects |
| 2026-10-20 | D-043 · TURN ARM OFF switches the arm off where it is, with a warning |
| 2026-10-20 | D-044 · SET HOME and GO HOME, with the rest pose, in one ARM POSES menu |
| 2026-10-22 | D-045 · SWITCH TO SIMULATION leaves the real arm where it is, with a warning and the PIN |
| 2026-10-23 | D-046 · The log says which device is not answering the network |
| 2026-10-23 | D-047 · The control panel's Pi sends raw readings; the station maps them and feeds the GUI as a gamepad |
| 2026-10-24 | D-048 · The station starts the control panel's program over SSH, until the panel boots itself |
| 2026-10-25 | D-049 · The panel's lights on 595s and ULN2803s, its displays on MAX7219s, and its Pi halted by the key |
| 2026-10-28 | D-050 · Block coding: TurboWarp's blocks reach a localhost bridge, which feeds the GUI as a gamepad |
| 2026-10-29 | D-051 · SHUT DOWN is never greyed out: wait for what is busy, or force it off |
| 2026-10-29 | D-052 · Printed tags on the camera tiles: outlined, and a green one is a button that opens its card |
| 2026-10-29 | D-053 · Assisted mode: one object-pose topic, fed by the sim's truth first and the tags later |
| 2026-10-31 | D-054 · Lidar scanning: Manual, Semi-auto and Automatic; a simulated lidar in the twin; a LIDAR side in the cameras window |
| 2026-10-31 | D-055 · A POWER SWITCHES icon: the plugs read and switched from a window of their own, without the station |
| 2026-11-02 | D-056 · A flashlight on the arm: its own ESP32 and driver, a brightness slider in CONTROLS, and the twin's spotlight following it |
| 2026-11-02 | D-057 · Block code changes the tool on the arm on the screen, never the real arm's |
| 2026-11-05 | D-058 · The magnet shares the flashlight's ESP32: one board, one owner |
| 2026-11-05 | D-059 · The gripper's control as two buttons, whatever the tool |
| 2026-11-05 | D-060 · The station's sound on the panel Pi's speakers too |
| 2026-11-06 | D-061 · The enclosure door's switch on the flashlight's ESP32 |
| 2026-11-06 | D-062 · Sounds on tagged objects: faint once seen, louder near the arm, full on the card |
| 2026-11-06 | D-063 · The adaptive gripper, a fifth tool in the TOOL dropdown |
| 2026-11-06 | D-064 · A radar of seen objects and a sound finder, drawn views on both sides of the cameras window |
| 2026-11-07 | D-065 · A vibration sensor on the arm, drawn as an ARM SHAKE view in the cameras window |
| 2026-11-10 | D-066 · Collision detection back on: each joint's angle against where it was sent, moving and at rest |
| 2026-11-10 | D-067 · A BNO055 motion sensor on the flashlight's ESP32, drawn in the ARM SHAKE view |
| 2026-11-11 | D-068 · Block code says only the station's phrases, unless a grown-up lets it say typed words |
| 2026-11-12 | D-069 · Station Lite: the station's own code on school laptops, all simulated, with ROS swapped out |
| 2026-11-12 | D-070 · A fixed camera has a rough place from where it hangs, and its things stay off /objects |
| 2026-11-16 | D-071 · The overhead and wrist cameras on the arm's Jetson, relayed to the station |
| 2026-11-18 | D-072 · Startup switches 1-6 and lights A-J: the station decides what each shows, the panel's Pi wakes the host, and CONTROLS has them on screen |
| 2026-11-18 | D-073 · A corner camera's rough place pans an object's song, and never makes it louder |
| 2026-11-18 | D-074 · A fixed camera learns its own place from tags the arm camera sees with it |
| 2026-11-18 | D-075 · Assisted mode goes to look for a thing only a fixed camera has seen |
| 2026-11-18 | D-076 · HOME goes up, across no lower than both ends, and down into HOME |
| 2026-11-19 | D-077 · A second camera Pi, `pi3`: each camera Pi starts only the cameras whose `host` is its own |
| 2026-11-21 | D-078 · The LIDAR side keeps only the slice; the cloud can remember only its last sweeps, and leaves with its tool |
| 2026-11-21 | D-079 · Panel switch 6 is SCREEN MODE: the arm freezes and the panel drives the screen |
| 2026-11-24 | D-080 · A power cut is seen and said: the emergency stop's silence, and RESTART EVERYTHING |
| 2026-11-30 | D-081 · The icon builds the workspace when `src/` has changed, and a failed start keeps its window |
| 2026-11-30 | D-082 · A plug that says OFF under a computer that came up on it is sent ON first |
| 2026-12-01 | D-083 · The TOOL dropdown on a station without the real arm |
| 2026-12-01 | D-084 · The startup switches end where they are left, however a child flips them |
| 2026-12-02 | D-085 · Switch 1 has the screens and a standing loading screen; switch 2 only the GUI |
| 2026-12-07 | D-086 · The camera computer holds its own fixed address, not the router's reservation |
| 2026-12-08 | D-087 · The station computer is replaced from a locked kit that teachers download |
