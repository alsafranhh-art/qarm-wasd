# QArm keyboard control (WASD)

Drive the Quanser QArm from a laptop keyboard. One MATLAB file, nothing else to install.

| Hold this key | The arm does |
|---|---|
| **A / D** | turns the base left / right |
| **W / S** | leans forward / back (shoulder) |
| **Q / E** | lifts / lowers the forearm (elbow) |
| **Space** | opens / closes the gripper (press once) |
| **H** | goes back home slowly |
| **Esc** | stops and quits |

Let go of a key and the arm stops. It moves at 30°/s and never goes past its safe limits.

## 1. What you need

- A **Windows laptop** with **MATLAB** and **QUARC** installed (the lab PC normally has both).
  To check QUARC, type `which hil_open` in MATLAB. It must print a path.
- The **QArm**, powered on, with its USB cable plugged into the laptop.

For practice mode (step 3) you only need MATLAB. No arm, no QUARC.

## 2. Download it

1. Download the ZIP: https://github.com/alsafranhh-art/qarm-wasd/archive/refs/heads/main.zip
   (or open https://github.com/alsafranhh-art/qarm-wasd and click **Code**, then **Download ZIP**).
2. Right-click the ZIP, choose **Extract All**, and put it somewhere easy, like the Desktop.
3. Open the extracted **`qarm-wasd-main`** folder. Everything is in there.

Or, if you have git:

```powershell
git clone https://github.com/alsafranhh-art/qarm-wasd
```

## 3. Practise first (no arm)

Double-click **`START-PRACTICE.bat`**. MATLAB opens with a small window.
Click that window, then hold the keys and watch the numbers change. Nothing moves.

(No .bat? In MATLAB, go to this folder and type `qarm_wasd('sim')`.)

## 4. Drive the real arm

1. Close any Simulink/QUARC model, `qarm_bridge`, or Quanser app that is using the arm.
2. Clear the table around the arm. Keep a hand near its power switch.
3. Double-click **`START.bat`** (or type `qarm_wasd` in MATLAB in this folder).
4. Wait for `QArm open.` in MATLAB. The base light turns green.
5. **Click the "QArm keyboard control" window**, then hold the keys.
6. Press **Esc** or close the window to stop. The arm stays where it is.

The arm starts from where it already is. It does not jump anywhere when you start.

## Settings

At the top of `qarm_wasd.m`:

| Setting | Default | Change it when |
|---|---|---|
| `SPEED_DEG` | 30 | You want it faster or slower (degrees per second) |
| `DIR` | `[1 1 1]` | A key moves the wrong way. Put `-1` for that joint (base, shoulder, elbow) |
| `GRIP_CLOSED` | 0.8 | The gripper squeezes too hard (lower it) or too weakly (raise it, max 1) |

## Troubleshooting

| Problem | Fix |
|---|---|
| Keys do nothing | Click the "QArm keyboard control" window first. It only hears keys when it is selected |
| "QUARC is not installed" | Install QUARC **after** MATLAB, or run `quarc_setup; savepath` in MATLAB |
| Error at `hil_open` | Check the USB cable and arm power. Close any other program using the arm |
| A key moves the wrong way | Change `DIR` (see Settings) |
| "MATLAB was not found" from the .bat | Open MATLAB yourself, go to this folder, type `qarm_wasd` |
| Want to check the code works | In MATLAB type `qarm_wasd('test')`. It should say `self-test passed` |

Full-size QArm only (USB board `qarm_usb`), not the QArm Mini.
