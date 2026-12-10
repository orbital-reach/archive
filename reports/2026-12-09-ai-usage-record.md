# AI Usage Record

**Project:** the Orbital Reach robot arm exhibit
**Period covered:** 2026-09-06, the first commit, to 2026-12-09
**Drafted:** 2026-12-09 by Claude Code, at the team's request, from the
project's own records. "How This Record Was Made", at the end, says which
records and how they were counted.

## Summary

The team used one AI tool for the whole project: **Claude Code**,
Anthropic's AI coding assistant, run inside VS Code. Claude Code works as an
agent. It reads and edits files and runs commands (builds, tests, the
simulator, and scripts that talk to the hardware) on the computer it runs
on. A team member directs it and approves what it does.

- **How much.** 852 of the 930 commits in the code repository (92%) credit
  Claude as a co-author. So do 74 of the 86 commits in the teachers' manual;
  the other 12 are merges.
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

## Tools and Models

Claude Code ran on two computers:

| Computer | What it was used for there |
|---|---|
| The development laptop (Windows, with Ubuntu under WSL2) | Most development, the simulator, the documents and the manual |
| The exhibit's station computer | Work on the exhibit itself, with the real arm, cameras and control panel attached |

Each commit's co-author line names the Claude model in use when the commit
was made. In the code repository:

| Model | Commits | First and last |
|---|---|---|
| Claude Opus 5.5 | 774 | 2026-09-28 to 2026-12-09 |
| Claude Opus 5 | 66 | 2026-09-10 to 2026-10-01 |
| Claude Fable 5.2 | 6 | 2026-11-12 to 2026-11-13 |
| Claude Fable 5 | 3 | 2026-11-16 |
| Claude Sonnet 5, Sonnet 5.5, Haiku 5.5 | 1 each | between 2026-09-10 and 2026-10-28 |

All 74 AI-credited commits in the manual name Claude Opus 5.5.

Commits per month in the code repository:

| Month | All commits | Crediting Claude |
|---|---|---|
| September 2026 | 149 | 108 |
| October 2026 | 394 | 388 |
| November 2026 | 272 | 255 |
| December 2026 (to the 9th) | 115 | 101 |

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
- Tested on the real exhibit and reported what they saw. The AI cannot see
  the exhibit, and several of its claims were corrected this way (see
  "Mistakes the AI Made").
- From October, approved in writing each run in which the AI moved the
  real arm, before it started (see "How the AI's Work Was Checked").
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

## Timeline

The decision numbers are the ones in the decision log. The appendix lists
every decision with its date.

| Dates | Main work | Decisions |
|---|---|---|
| 2026-09-06 to 09-15 | The team set up the repository. Then a first arm model, its controllers, keyboard control and the Gazebo simulator, joint editing, a head-relative control mode and a flexible gripper. The first commit crediting Claude is on 2026-09-10 | none yet |
| 2026-09-17 to 09-22 | The student GUI designed: a desktop app rather than a web page, missions and cameras. The station computer changed from a Raspberry Pi 4 to an x86 mini-desktop after the 3D view froze the Pi, and the Pi became the camera computer | D-001 to D-016 |
| 2026-09-28 to 10-02 | Video from the camera Pi reaching the GUI; the live 3D arm view embedded; simulated camera views; the first link to the real myCobot 280 arm, and measurements of its timing | D-017 to D-021 |
| 2026-10-07 to 10-15 | The real arm's speed settings; smart plugs to switch the arm and the camera Pi on and off; a gamepad; lidar views; room lighting; a choice of tool on the arm; a PIN for adults' actions; sound and music; mission completion and a Lunar Lander game; a rest pose; a notice when the arm hits something; an electromagnet tool; simulated scenes for missions; the physical control panel's design | D-022 to D-041 |
| 2026-10-20 to 10-31 | Printed tags that identify objects; an arm poses menu; the control panel's Raspberry Pi and circuit board; block coding with TurboWarp; a SHUT DOWN button that is never greyed out; an assisted mode; lidar scanning; a window to switch the smart plugs without the GUI | D-042 to D-055 |
| 2026-11-02 to 11-12 | A flashlight, the magnet and the door switch on ESP32 boards; sounds on tagged objects; the adaptive gripper as a fifth tool; a radar view; vibration and motion sensors; collision detection; Station Lite, a simulation-only GUI for school laptops; fixed cameras | D-056 to D-070 |
| 2026-11-16 to 11-24 | Cameras on the arm's own computer; the control panel's startup switches and lights; fixed cameras locating themselves; assisted mode searching for objects; a new path into the home pose (up, across, then down); a second camera Pi (retired 2026-12-08); the lidar's point cloud; SCREEN MODE (the panel drives the screen); detecting a power cut. The teachers' manual repository started on 2026-11-18 | D-071 to D-080 |
| 2026-11-28 to 12-02 | The team's 3D-printed arm end and teammates' CAD added to the arm's model; Station Lite improved; the GUI rebuilding itself when the code has changed; recovering a smart plug that reports the wrong state; the control panel moved to a Raspberry Pi 3 B+; presentation preparation | D-081 to D-085 |
| 2026-12-03 to 12-09 | The teachers' manual written and reorganized: plain words, wiring diagrams, screenshots, pictures of the mission steps taken in the simulator, troubleshooting, a QR code page and a PDF version. Pages and scripts for replacing each computer; the move to the orbital-reach GitHub organization; a private repository for passwords; this archive | D-086, D-087 |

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

## Mistakes the AI Made, and What Changed

A sample, from the project's own records (`CLAUDE.md` and
`docs/mycobot-hardware.md` in the code repository):

| Date | What the AI got wrong | How it was found | What changed |
|---|---|---|---|
| 2026-09-30 | Estimated the arm's control loop at about 25 Hz with a 40 ms round trip, and a second estimate gave 80 to 90 Hz end to end | Measured: 102.6 Hz and 8.8 to 10.7 ms for the first, and 55.6 Hz for the second, which revealed a hard limit of 50 Hz on the control path | Numbers must be measured or marked ESTIMATED |
| 2026-09-30 | Two commits (`792d9f0`, `dad2301`) described edits that had failed and were never made | The edit script failed, but the commit ran in the same command | Edit, check, then commit in a separate step |
| 2026-09-30 | Documented a relay script as writing nothing to the arm's computer, while the vendor's logging inside it was adding to a log file there | Found by checking which files the running program had open | Check the machine before saying what a program does to it |
| 2026-10-02 | A session started moving the real arm (for 24 s) two minutes after announcing it to another AI session, with no reply, while a team member stood at the arm about to work on it | The other session's "please don't drive the arm" arrived during the run. The moves were small and slow, which was luck | Written approval from the team before any run in which the AI moves the arm |
| 2026-10-08 | Told the operator that the tool "points roughly upward", from joint angles added up in its head, and stopped an approved test | The operator, looking at the arm, saw it was level. The kinematics model put it 1° from level | The arm's pose is worked out from the kinematics model |
| 2026-10-13 | Reported that the gripper responds within 0.04 s, which was when a status flag changed | The operator still saw a delay. Measuring the jaws themselves showed no motion for 0.13 to 0.2 s after each command | Measure what the person sees, not a status flag |
| 2026-10-30 | Told the operator that no log survived from a run where the real arm jittered | A search cut short had hidden it. The log was found the next day | A search proves something is absent only if it was complete |
| 2026-11-02 | A file-writing method dropped the permission that lets two scripts run, and the simulator kept failing to start and retrying | The team noticed the GUI lagging | A test now checks that every installed program can be run |

## Sessions on the Development Laptop, 2026-10-28 to 2026-12-09

This laptop's Claude Code session logs go back to 2026-10-28; older ones are
no longer on it. The logs hold 53 sessions and 184 requests typed by the
team. Some sessions ran at the same time, and the dates are US Eastern.

| Date | Requests | What was asked |
|---|---|---|
| 2026-10-28 | 1 | Whether the myCobot 280 arm had ever been calibrated, and whether it needed to be |
| 2026-11-28 | 16 | Adding the team's 3D-printed arm-end assembly to the arm's model from its CAD; running Station Lite and changing it (no camera window, a tab listing the keyboard controls, block coding beside the arm view, no walls) |
| 2026-11-29 | 1 | Bundling local commits so the team could push them |
| 2026-11-30 | 4 | The same, and whether the new CAD appears in the 3D view on the station computer |
| 2026-12-01 | 31 | Adding teammates' CAD files to the repositories; swapping the gripper's fingers for the team's scoops in the model; two merge conflicts; presentation preparation (the software's layout, and how its ROS 2 layers fit together, explained at the right depth) |
| 2026-12-02 | 8 | Presentation preparation: the network; why the camera Pi only streams video and the arm runs no ROS; what someone on the exhibit's network could reach |
| 2026-12-03 | 4 | A lidar fault reported on the real arm, and its possible causes |
| 2026-12-05 | 40 | The teachers' manual: a control panel reference page; how to open the manual; collapsible, numbered sections; clearer titles and plainer words for readers outside the school; sections ordered by need; matching pages for sound and lighting; screenshots of the software; a picture for every mission step, taken in the simulator; troubleshooting entries from the team's list |
| 2026-12-06 | 6 | Wiring diagrams in the manual, redrawn in KiCad rather than taken from the builders' drawings; moving the code repository to the orbital-reach organization |
| 2026-12-07 | 11 | Fixing the 3D arm view on the laptop; a QR code page for the manual; the video system's specifications explained; a button that makes the manual into a PDF; pages and scripts for replacing each computer; a list of the manual's open to-dos |
| 2026-12-08 | 36 | Finishing those to-dos; GitHub access for teachers; the move off Georgia Tech's GitHub; more troubleshooting (the emergency stop, sound, the router's start-up); what the control panel's Pi does when it is unplugged or switched off |
| 2026-12-09 | 26 | A private repository for passwords and the station computer's restore kit, and two-factor login for teachers; setting up this archive; drawn diagrams where photos could not be used; simple guides for the students; this record |

## What This Record Does Not Cover

- **Sessions before 2026-10-28 on the laptop.** Claude Code deletes old
  session logs. Before that date, the commits and the decision log are the
  record.
- **The session logs on the station computer.** They were not read for this
  record. The commits made there are counted above, because they reached
  the repository.
- **Commits without a co-author line can still contain AI work.** Claude
  Code's own notes on the development laptop record that joint editing
  (`d2a2737`, 2026-09-11) and the head-relative mode (`24572e2`, 2026-09-15)
  were built with it, and neither commit carries the line. The reverse is also true: a commit that
  credits Claude may hold the team's own work. The counts show which
  commits the AI helped make, not how much of each one it wrote.
- **Other AI tools, and teammates' own AI use**, such as chat assistants in
  a browser or AI features in other programs, are not in these records.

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
- The teachers' manual (`github.com/orbital-reach/manual`): `git log` in the
  same way.

## How This Record Was Made

Claude Code drafted this record on 2026-12-09 from these sources:

- **Commit counts:** `git log` in the code, manual and archive repositories,
  counting the commits whose message contains a `Co-Authored-By: Claude`
  line, by month and by model.
- **Decision dates:** the date each `### D-0nn` heading was first committed
  to `docs/station-decisions.md` (`git log -S`).
- **Sessions:** the development laptop's Claude Code logs for the code
  repository, in its `~/.claude/projects/` folder. Requests are the messages a
  person typed. Automatic summaries, interruptions, and copies of the same
  message in a resumed session are left out. The "What was asked" column
  paraphrases them.
- **Mistakes:** the dated entries in `CLAUDE.md` and
  `docs/mycobot-hardware.md`, which were written when each mistake was
  found.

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
