# The camera chip

## Set up

1. Unpack the ZIP. In Visual Studio Code, a free text editor, choose File, Open Folder. Then choose Terminal, New Terminal.
2. Install Icarus Verilog, a free simulator.
   - **Windows:** take the newest x64 installer from https://bleyer.org/icarus and tick the box that adds it to the PATH, the list of places where the terminal looks for programs.
   - **macOS:** `brew install icarus-verilog`. This needs Homebrew, from https://brew.sh.
   - **Linux:** `sudo apt install iverilog`
3. Close the terminal and open a new one. Type the two lines below. They must end with "wrong points: 0 of 10" and a few counts. If Windows does not know `iverilog`, run the installer again and tick that box.

```
iverilog -o cam old.v test.v
vvp cam +picture=pictures/first.txt
```

**No installation?** Open https://colab.research.google.com/github/welica-app/ai-chip-bird-camera/blob/main/Camera.ipynb. It runs in the browser and needs a Google account.

## The commands

| You want to | Change this |
|---|---|
| use another chip | `old.v` in the first line, for example to `new.v` or `part_4/three.v` |
| use another picture | the name in the second line, for example to `pictures/small.txt` |
| see the trace, from tick 1 | add `+trace=1` to the second line |

After you change a chip, run both lines again. Each run saves the new picture as `picture.bmp` in this folder. Open it with a double click in your file manager. The next run writes over it.

Hints are in `hints/`. Open one at a time.
