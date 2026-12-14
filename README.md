# QArm Keyboard Control (WASD)

Move a **Quanser QArm** robot arm with your laptop keyboard, like in a video game.
Hold **W A S D** and the arm moves. Let go and it stops.

You can also **practise with no robot at all**. You only need MATLAB for that.

---

## Contents

1. [The short version](#1-the-short-version)
2. [What you need](#2-what-you-need)
3. [Install the software (only once)](#3-install-the-software-only-once)
4. [Download this program](#4-download-this-program)
5. [Practise with no robot](#5-practise-with-no-robot)
6. [Drive the real robot arm](#6-drive-the-real-robot-arm)
7. [The keys](#7-the-keys)
8. [Safety rules](#8-safety-rules)
9. [Problems and how to fix them](#9-problems-and-how-to-fix-them)
10. [Settings you can change](#10-settings-you-can-change)
11. [Words explained](#11-words-explained)
12. [What each file is](#12-what-each-file-is)

---

## 1. The short version

Already have MATLAB and QUARC? Then:

1. Download: **https://github.com/alsafranhh-art/qarm-wasd/archive/refs/heads/main.zip**
2. Right-click the ZIP, **Extract All**.
3. Open the folder and double-click **`START-PRACTICE.bat`** (no robot) or **`START.bat`** (real robot).
4. **Click the small "QArm keyboard control" window.** Hold the keys.
5. Press **Esc** to stop.

Never done this before? Read on. Every step is explained below.

---

## 2. What you need

| What | Why | Where to get it | Practice mode? | Real robot? |
|---|---|---|---|---|
| **Windows laptop** | Runs everything | You have it | Needed | Needed |
| **MATLAB** | The program runs inside MATLAB | MathWorks website (see [3.1](#31-install-matlab)) | Needed | Needed |
| **QUARC** | Lets MATLAB talk to the robot | Your lab or Quanser (see [3.2](#32-install-quarc)) | Not needed | Needed |
| **This program** | The keyboard control | This page (see [4](#4-download-this-program)) | Needed | Needed |
| **Quanser QArm** (full size) | The robot arm | Your lab | Not needed | Needed |
| **USB cable** | Connects the arm to the laptop | Comes with the arm | Not needed | Needed |

> This works with the **full-size QArm only**, not the small **QArm Mini**.

---

## 3. Install the software (only once)

Skip this whole part if you use the lab computer. It normally has MATLAB and QUARC already.
To check, see [3.3](#33-check-that-it-worked).

### 3.1 Install MATLAB

MATLAB is paid software. Most universities give it to students for free.

1. Go to **https://www.mathworks.com/downloads/**
2. Click **Sign In**. Make an account with your **university email**. That is how your
   university's free license finds you.
3. Click the download button for the newest MATLAB and run the file you get.
4. Sign in again inside the installer and pick your license.
5. When it asks which products to install, **MATLAB** is enough for this program.
   (If the QUARC installer later says it needs **Simulink**, run the MATLAB installer again
   and add Simulink.)
6. Wait for it to finish. It takes a while. Open MATLAB once from the Start menu to be sure it works.

No university license? Ask your teacher or lab admin. You cannot use this program without MATLAB.

### 3.2 Install QUARC

QUARC is made by **Quanser** (the company that makes the robot). It needs a license.
**Only needed for the real robot.**

1. Get the QUARC installer and license from your **lab admin / teacher**, or from Quanser
   (https://www.quanser.com) if your lab bought it.
2. Install it **after** MATLAB. Order matters: QUARC hooks itself into the MATLAB you already have.
3. Use a QUARC version that matches your MATLAB version. (The lab used MATLAB R2026a with QUARC 2026.)
4. Restart the computer when it is done. QUARC also installs the USB driver for the arm.

### 3.3 Check that it worked

1. Open MATLAB.
2. Click inside the big **Command Window** (the area with `>>`).
3. Type this and press Enter:

   ```
   which hil_open
   ```

4. **It prints a file path?** QUARC is ready.
   **It says "not found"?** Type `quarc_setup; savepath` and press Enter, then try again.
   Still not found? QUARC is not installed. Go back to [3.2](#32-install-quarc).

---

## 4. Download this program

You do **not** need a GitHub account.

1. Click this link: **https://github.com/alsafranhh-art/qarm-wasd/archive/refs/heads/main.zip**
   A file called `qarm-wasd-main.zip` downloads (usually into your **Downloads** folder).
2. Open your **Downloads** folder.
3. **Right-click** `qarm-wasd-main.zip` and choose **Extract All...**, then **Extract**.
   > Do not skip this. Opening files from inside the ZIP without extracting them will **not** work.
4. A normal folder called **`qarm-wasd-main`** appears. Move it somewhere easy, like your **Desktop**.
5. Open it. You should see these files:
   - `START.bat`
   - `START-PRACTICE.bat`
   - `qarm_wasd.m`
   - `README.md`

(Know git? `git clone https://github.com/alsafranhh-art/qarm-wasd` does the same.)

---

## 5. Practise with no robot

Do this first. Nothing can break.

1. Double-click **`START-PRACTICE.bat`**.
   - If Windows says **"Windows protected your PC"**: click **More info**, then **Run anyway**.
     (Windows says this about any file downloaded from the internet.)
2. MATLAB opens (this can take a minute). Then a small window called
   **"QArm keyboard control"** appears. It says **PRACTICE MODE (no arm)**.
3. **Click once inside that small window.** It only listens to keys when it is selected.
4. Hold the keys (see [7](#7-the-keys)) and watch the numbers change.
5. Press **Esc** to stop.

**The .bat did not work?** Do it by hand:

1. Open MATLAB.
2. At the top of MATLAB is the **Current Folder** bar. Click the small **folder icon** next to it
   and choose your **`qarm-wasd-main`** folder.
3. In the Command Window type `qarm_wasd('sim')` and press Enter.

---

## 6. Drive the real robot arm

### Before you start

1. **Clear the table** around the arm. Nothing within its reach, no hands, no cables.
2. Plug the arm's **power** in and switch it **on**.
3. Plug the arm's **USB cable** into the laptop.
4. Close anything else that uses the arm: Simulink models, `qarm_bridge`, other Quanser apps.
   Only one program can talk to the arm at a time.
5. Know where the arm's **power switch** is. Keep a hand near it.

### Start it

1. Double-click **`START.bat`**.
   (Or open MATLAB, go to the folder like in [section 5](#5-practise-with-no-robot), and type `qarm_wasd`.)
   (Or double-click `qarm_wasd.m`, then press the green **Run** button in MATLAB. If MATLAB asks,
   click **Change Folder**.)
2. Wait until MATLAB prints **`QArm open.`** The light on the robot's base turns **green**.
3. The small window says **ARM CONNECTED - keep the area clear**.
4. **Click once inside the small window.**
5. Hold a key. Start with **A** or **D** (base turns slowly) to get a feel for it.

The arm starts from wherever it already is. It does **not** jump anywhere when you start.

### Stop it

- Press **Esc**, or close the small window. The arm **freezes where it is**.
- Something going wrong? **Let go of the keys**, then press **Esc**. In an emergency, **switch off the power**.

---

## 7. The keys

**Hold** a key to move. **Let go** to stop.

| Key | What the arm does | Part of the arm |
|---|---|---|
| **A** | Turns left | Base (the bottom that spins) |
| **D** | Turns right | Base |
| **W** | Leans forward | Shoulder (the lowest bend) |
| **S** | Leans back | Shoulder |
| **Q** | Lifts the forearm up | Elbow (the middle bend) |
| **E** | Lowers the forearm | Elbow |
| **Space** | Opens / closes the gripper (press once, not hold) | Gripper (the hand) |
| **H** | Goes slowly back to the home position | All joints |
| **Esc** | Stops the program | |

Tips:
- You can hold two keys at once, for example **W + Q**.
- Move in small steps. Tap, look, tap again.
- To pick something up: open the gripper (**Space**), move above the object, lower it,
  then close the gripper (**Space**).

---

## 8. Safety rules

The program helps, but a person must always watch the arm.

- **Always watch the arm** while a key is pressed.
- **Nobody's hands** inside the arm's reach while it is on.
- **Know where the power switch is.** Turning it off stops everything.
- The program limits the speed (30 degrees per second) and stops each joint
  before it reaches the end of its range.
- If the small window loses focus (you click another program), the arm stops within 1 second.
- Closing the program never moves the arm. It just freezes.

---

## 9. Problems and how to fix them

### Downloading

| Problem | Fix |
|---|---|
| The link shows a page instead of downloading | Go to https://github.com/alsafranhh-art/qarm-wasd, click the green **Code** button, then **Download ZIP** |
| I can't find the downloaded file | Look in your **Downloads** folder. Or press Ctrl+J in your browser |
| Double-clicking a .bat does nothing / errors | You probably did not **Extract All**. See [section 4](#4-download-this-program), step 3 |

### Starting

| Problem | Fix |
|---|---|
| "Windows protected your PC" | Click **More info**, then **Run anyway** |
| "MATLAB was not found" | Open MATLAB yourself and start it by hand (see [section 5](#5-practise-with-no-robot)) |
| "Undefined function qarm_wasd" | MATLAB is in the wrong folder. Use the Current Folder bar to open `qarm-wasd-main` |
| "QUARC is not installed" / "hil_open not found" | See [3.3](#33-check-that-it-worked). Practice mode still works without QUARC |
| Error at `hil_open` | Arm switched off, USB not plugged in, or another program is using the arm. Fix it and start again |

### While driving

| Problem | Fix |
|---|---|
| Keys do nothing | **Click inside the small "QArm keyboard control" window** first |
| Arm moves for a moment, then stops while I hold the key | The window lost focus. Click it again |
| A key moves the arm the wrong way | Change `DIR` (see [section 10](#10-settings-you-can-change)) |
| Arm stops before reaching where I want | It hit its safety limit. That is on purpose |
| Gripper squeezes too hard or too weakly | Change `GRIP_CLOSED` (see [section 10](#10-settings-you-can-change)) |
| "Invalid reading from the QArm" | The cable came loose or the arm lost power. Check both and start again |

### Is the program itself OK?

In MATLAB, in the program's folder, type `qarm_wasd('test')`. It should say **`qarm_wasd self-test passed.`**

---

## 10. Settings you can change

Open `qarm_wasd.m` in MATLAB (double-click it). The settings are near the top, under
`settings (tune here)`. Change the number, save (Ctrl+S), and start again.

| Setting | Normal value | What it does |
|---|---|---|
| `SPEED_DEG` | `30` | How fast the arm moves, in degrees per second. Smaller = slower and safer |
| `DIR` | `[1 1 1]` | Direction for base, shoulder and elbow. If a key moves the wrong way, change that joint's `1` to `-1`. Example: elbow backwards → `[1 1 -1]` |
| `GRIP_CLOSED` | `0.8` | How tight the gripper closes. `0` = open, `1` = fully closed |

---

## 11. Words explained

| Word | Meaning |
|---|---|
| **QArm** | A small robot arm for schools, made by Quanser |
| **Quanser** | The company that makes the QArm and QUARC |
| **MATLAB** | A program for maths and engineering. This control program runs inside it |
| **QUARC** | Quanser software that lets MATLAB send commands to the robot |
| **ZIP** | One file that holds many files packed together. You must **Extract** it first |
| **Extract All** | Unpacks a ZIP into a normal folder |
| **.bat file** | A shortcut file. Double-click it and it starts MATLAB with the right command |
| **Command Window** | The part of MATLAB with `>>` where you type commands |
| **Current Folder** | The folder MATLAB is looking in. It must be the program's folder |
| **Joint** | A part of the arm that turns: base, shoulder, elbow, wrist |
| **Gripper** | The "hand" at the end of the arm that opens and closes |
| **Practice mode / sim** | Runs the program with no robot. Nothing moves, you just see the numbers |
| **GitHub** | The website where this program is stored |

---

## 12. What each file is

| File | What it is |
|---|---|
| `START-PRACTICE.bat` | Double-click: practice mode, no robot needed |
| `START.bat` | Double-click: drive the real robot |
| `qarm_wasd.m` | The program itself (MATLAB code) |
| `README.md` | This guide |
