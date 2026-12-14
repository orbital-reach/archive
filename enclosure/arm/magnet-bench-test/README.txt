ARM BENCH - the magnet test, with only the arm, a monitor, keyboard and mouse
==========================================================================

This stick holds a copy of scripts/mycobot_bench.py from the arm_ws repo.
If the repo's copy changes, copy it here again. Full write-up:
docs/mycobot-hardware.md section 11.

START
 1. Arm OFF. Plug the monitor (HDMI), keyboard and mouse into the arm's base.
 2. Power the arm on. The desktop logs itself in - no password.
 3. Plug in this stick.
 4. Open a terminal: the black ">_" icon in the dock at the bottom.
 5. Type exactly:

        /usr/bin/python3 /media/er/ARMTEST/mycobot_bench.py

    "No such file"?  Type  udisksctl mount -b /dev/sda1  then try again.
 6. Click the window once so it has the keyboard.

KEYS
    1-6          pick a joint
    LEFT/RIGHT   hold to jog it (or A/D). Let go = it stops.
    R  R         switch the picked joint OFF (limp). Joints 2-5 may SLUMP:
                 hand ready to catch the arm.
    H  H         switch it back ON. UNTESTED whether it holds where it is
                 or swings back to where it was. Hands clear.
    B            new baseline (the "change" column goes back to 0)
    M            mark: magnet ON     N   mark: magnet OFF
    Q            quit

THE TEST
  - Put a strip of tape on each joint as a pointer, and film the ARM and the
    SCREEN together with a phone.
  - First: no magnet, 30 s. Note the "spread" column. On the bench it was 0.
  - Joint 1 first, switched OFF (R R) - it cannot slump. Then joint 1 ON.
    Then the others.
  - Weakest magnet first. Come in slowly from far away. Press M as it
    arrives, N as it leaves.

  !! A switched-ON joint can MOVE BY ITSELF if the magnet fools its sensor.
  !! No program can stop that. The arm's POWER SWITCH is the stop.
  !! And the screen may then look normal - watch the arm, not the numbers.

    torque OFF, joint stays put, count changes  -> the magnet disturbs the sensor
    torque ON,  joint MOVES                     -> the servo was fooled
    nothing changes                             -> no effect at that distance

FINISH
  - Q to quit. The log is bench_*.csv on this stick (the name's date is
    wrong - the arm's clock is - but the order is right).
  - Shut the arm down from its Menu BEFORE pulling power.
  - Take the stick out only after the program has quit.
