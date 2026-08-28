# Neovim Keybindings Reference

> Default Neovim keybindings + custom keybindings from my C / C++ / Python `init.lua`.

## How to Read This Guide

Neovim has different **modes**.

The most important ones for now are:

| Mode        | Purpose                              |
| ----------- | ------------------------------------ |
| **Normal**  | Moving around and executing commands |
| **Insert**  | Typing/editing text                  |
| **Visual**  | Selecting text                       |
| **Command** | Running commands beginning with `:`  |

If you ever get confused:

```text
Esc
```

Pressing `Esc` takes you back to **Normal mode**.

My custom **Leader key** is:

```text
Space
```

So:

```text
<leader>ff
```

means:

```text
Space → f → f
```

---

# 1. Entering and Leaving Insert Mode

| Key   | Mode   | Action                                   |
| ----- | ------ | ---------------------------------------- |
| `i`   | Normal | Start typing before the cursor           |
| `a`   | Normal | Start typing after the cursor            |
| `o`   | Normal | Create a new line below and start typing |
| `O`   | Normal | Create a new line above and start typing |
| `I`   | Normal | Start typing at beginning of line        |
| `A`   | Normal | Start typing at end of line              |
| `Esc` | Insert | Return to Normal mode                    |

The most important combination to remember is:

```text
i
↓
type code
↓
Esc
```

---

# 2. Basic Movement

Instead of using arrow keys, Neovim uses:

| Key | Action |
| --- | ------ |
| `h` | Left   |
| `j` | Down   |
| `k` | Up     |
| `l` | Right  |

Think:

```text
        k
        ↑

    h ←   → l

        ↓
        j
```

You can combine movements with numbers.

```text
5j
```

means:

> Move down 5 lines.

```text
10k
```

means:

> Move up 10 lines.

---

# 3. Moving Around a Line

| Key | Action                    |
| --- | ------------------------- |
| `w` | Next word                 |
| `b` | Previous word             |
| `e` | End of word               |
| `0` | Beginning of line         |
| `^` | First non-space character |
| `$` | End of line               |

Example:

```text
int calculate_total(int value);
^        →        →       $
```

---

# 4. Moving Around the File

| Key      | Action                |
| -------- | --------------------- |
| `gg`     | First line            |
| `G`      | Last line             |
| `10G`    | Go to line 10         |
| `50G`    | Go to line 50         |
| `Ctrl-d` | Scroll half-page down |
| `Ctrl-u` | Scroll half-page up   |

Because my config uses normal line numbers, if I see:

```text
37 │ printf("Hello");
```

I can jump there with:

```text
37G
```

---

# 5. Editing

| Key      | Action                            |
| -------- | --------------------------------- |
| `x`      | Delete character                  |
| `dd`     | Delete/cut line                   |
| `D`      | Delete from cursor to end of line |
| `dw`     | Delete word                       |
| `cw`     | Change word                       |
| `ciw`    | Change word under cursor          |
| `u`      | Undo                              |
| `Ctrl-r` | Redo                              |
| `.`      | Repeat last change                |

Examples:

```text
dd
```

deletes the current line.

```text
3dd
```

deletes 3 lines.

```text
dw
```

deletes a word.

---

# 6. Copy and Paste

Vim calls copying **yanking**.

| Key   | Action             |
| ----- | ------------------ |
| `yy`  | Copy current line  |
| `2yy` | Copy 2 lines       |
| `yw`  | Copy word          |
| `p`   | Paste after/below  |
| `P`   | Paste before/above |

Example:

```text
yy
```

Move somewhere else:

```text
j
j
j
```

Then:

```text
p
```

---

# 7. Visual Mode

Visual mode is used to select text.

| Key      | Action                 |
| -------- | ---------------------- |
| `v`      | Character selection    |
| `V`      | Whole-line selection   |
| `Ctrl-v` | Block/column selection |
| `y`      | Copy selection         |
| `d`      | Delete selection       |
| `>`      | Indent                 |
| `<`      | Unindent               |

Example:

```text
v
```

Move with:

```text
j
k
h
l
```

Then:

```text
y
```

to copy the selection.

---

# 8. Searching

Start a search with:

```text
/
```

Example:

```text
/printf
```

Then:

| Key | Action                                |
| --- | ------------------------------------- |
| `n` | Next result                           |
| `N` | Previous result                       |
| `*` | Search for word under cursor          |
| `#` | Search backward for word under cursor |

My configuration uses:

```lua
vim.opt.ignorecase = true
vim.opt.smartcase = true
```

So:

```text
/hello
```

can find:

```text
hello
Hello
HELLO
```

But:

```text
/Hello
```

becomes case-sensitive.

---

# 9. Saving and Quitting

| Command | Action                       |
| ------- | ---------------------------- |
| `:w`    | Save                         |
| `:q`    | Quit                         |
| `:wq`   | Save and quit                |
| `:q!`   | Quit without saving          |
| `:wa`   | Save all open modified files |
| `:qa`   | Quit everything              |
| `:wqa`  | Save everything and quit     |

Emergency exit:

```text
Esc
:q!
Enter
```

---

# 10. Opening Files

Open another file:

```text
:e main.c
```

For example:

```text
:e bst.c
```

or:

```text
:e inc/bst.h
```

Open Neovim's built-in directory browser:

```text
:e .
```

---

# 11. Buffers

An opened file is usually stored in a **buffer**.

For example:

```text
main.c
bst.c
bst.h
```

might all be open as buffers.

List them:

```text
:ls
```

Next buffer:

```text
:bn
```

Previous buffer:

```text
:bp
```

Open a specific buffer:

```text
:b main.c
```

---

# 12. My Custom Buffer Shortcuts

My `init.lua` adds:

| Key         | Action               |
| ----------- | -------------------- |
| `Tab`       | Next buffer          |
| `Shift-Tab` | Previous buffer      |
| `Space b d` | Close current buffer |

So I can quickly do:

```text
main.c
   ↓ Tab

bst.c
   ↓ Tab

bst.h
```

And:

```text
Shift-Tab
```

moves backward.

---

# 13. Split Windows

Vertical split:

```text
:vsp bst.c
```

Result:

```text
┌──────────────────┬──────────────────┐
│                  │                  │
│      main.c      │      bst.c       │
│                  │                  │
└──────────────────┴──────────────────┘
```

Horizontal split:

```text
:sp bst.c
```

Result:

```text
┌─────────────────────────────────────┐
│               main.c                │
├─────────────────────────────────────┤
│                bst.c                │
└─────────────────────────────────────┘
```

---

# 14. My Custom Window Movement

Normally Neovim uses:

```text
Ctrl-w h
Ctrl-w j
Ctrl-w k
Ctrl-w l
```

My configuration makes this easier:

| Key      | Action       |
| -------- | ------------ |
| `Ctrl-h` | Left window  |
| `Ctrl-j` | Window below |
| `Ctrl-k` | Window above |
| `Ctrl-l` | Right window |

Think:

```text
             Ctrl-k
                ↑

Ctrl-h   ←   WINDOW   →   Ctrl-l

                ↓
             Ctrl-j
```

---

# 15. Telescope — Finding Files

My configuration includes **Telescope**.

This is one of the main ways I find files.

## Find files

```text
Space f f
```

Meaning:

```text
Space
  ↓
find
  ↓
file
```

Start typing:

```text
main
```

and Telescope searches for files matching `main`.

## Search text inside the project

```text
Space f g
```

Useful when I know some code exists but don't know which file contains it.

For example, search:

```text
insert_node
```

Telescope can find every place `insert_node` appears.

## Show open buffers

```text
Space f b
```

## Search Neovim help

```text
Space f h
```

### Telescope Shortcuts

| Key         | Action              |
| ----------- | ------------------- |
| `Space f f` | Find files          |
| `Space f g` | Search project text |
| `Space f b` | Find open buffers   |
| `Space f h` | Search Neovim help  |

---

# 16. LSP — Programming Features

My configuration uses language servers.

For C and C++:

```text
clangd
```

For Python:

```text
pyright
```

These give Neovim IDE-like programming features.

---

# 17. Go to Definition

Put the cursor on a function:

```c
calculate_total();
^^^^^^^^^^^^^^^
```

Press:

```text
gd
```

Neovim jumps to its definition.

| Key  | Action           |
| ---- | ---------------- |
| `gd` | Go to definition |

---

# 18. Show Documentation

Put the cursor on something like:

```c
printf
```

Press:

```text
K
```

Neovim shows information about it.

| Key | Action                                 |
| --- | -------------------------------------- |
| `K` | Show documentation / hover information |

---

# 19. Rename Variables and Functions

Put the cursor on:

```c
int total;
    ^^^^^
```

Press:

```text
Space r n
```

Enter the new name.

The language server can rename references across the code.

| Key         | Action        |
| ----------- | ------------- |
| `Space r n` | Rename symbol |

---

# 20. Errors and Warnings

My config displays diagnostics from `clangd` and `pyright`.

Show details about the current error:

```text
Space e
```

Next error:

```text
]d
```

Previous error:

```text
[d
```

| Key         | Action                     |
| ----------- | -------------------------- |
| `Space e`   | Show error details         |
| `]d`        | Next diagnostic            |
| `[d`        | Previous diagnostic        |
| `Space c a` | Code action / possible fix |

---

# 21. Autocomplete

While typing code, autocomplete suggestions can appear.

Example:

```c
pri
```

may suggest:

```text
printf
```

My completion keys are:

| Key          | Action                    |
| ------------ | ------------------------- |
| `Ctrl-j`     | Next suggestion           |
| `Ctrl-k`     | Previous suggestion       |
| `Enter`      | Accept suggestion         |
| `Ctrl-Space` | Open suggestions manually |
| `Ctrl-e`     | Close suggestions         |

These apply while the completion menu is active.

---

# 22. Saving With My Custom Shortcut

Normal Neovim:

```text
:w
```

My shortcut:

```text
Space w
```

Both save the file.

| Key       | Action |
| --------- | ------ |
| `Space w` | Save   |
| `Space q` | Quit   |

---

# 23. C Programming

For a simple C file:

```text
main.c
```

My config provides:

```text
Space c c
```

to compile.

It runs approximately:

```bash
gcc -Wall -Wextra -g main.c -o main
```

Then:

```text
Space c r
```

runs:

```bash
./main
```

| Key         | Action                 |
| ----------- | ---------------------- |
| `Space c c` | Compile current C file |
| `Space c r` | Run compiled C program |

### Important

The current shortcut specifically uses:

```text
gcc
```

So it is currently a **C compilation shortcut**.

`clangd`, syntax highlighting, autocomplete, diagnostics, `gd`, `K`, etc. already support both **C and C++**.

The compile shortcut should later be changed to automatically use:

```text
.c
    ↓
gcc

.cpp / .cc / .cxx
    ↓
g++
```

---

# 24. Python Programming

Open:

```bash
nvim program.py
```

Run it with:

```text
Space p r
```

This executes approximately:

```bash
python3 program.py
```

| Key         | Action                  |
| ----------- | ----------------------- |
| `Space p r` | Run current Python file |

---

# 25. Running Terminal Commands

Neovim can execute shell commands using:

```text
:!
```

For example:

```text
:!ls
```

Compile C:

```text
:!gcc main.c -o main
```

Run:

```text
:!./main
```

Compile C++:

```text
:!g++ main.cpp -o main
```

Run Python:

```text
:!python3 program.py
```

---

# 26. Terminal Inside Neovim

Open a terminal:

```text
:terminal
```

You can also put it in a split:

```text
:split
:terminal
```

To leave Terminal mode and return to Normal mode:

```text
Ctrl-\ Ctrl-n
```

---

# 27. Custom Keybindings Summary

| Key         | Action              |
| ----------- | ------------------- |
| `Space w`   | Save                |
| `Space q`   | Quit                |
| `Space f f` | Find files          |
| `Space f g` | Search project text |
| `Space f b` | Find open buffers   |
| `Space f h` | Search Neovim help  |
| `Tab`       | Next buffer         |
| `Shift-Tab` | Previous buffer     |
| `Space b d` | Close buffer        |
| `Ctrl-h`    | Left split          |
| `Ctrl-j`    | Lower split         |
| `Ctrl-k`    | Upper split         |
| `Ctrl-l`    | Right split         |
| `gd`        | Go to definition    |
| `K`         | Show documentation  |
| `Space r n` | Rename symbol       |
| `Space c a` | Code action         |
| `Space e`   | Show diagnostic     |
| `]d`        | Next diagnostic     |
| `[d`        | Previous diagnostic |
| `Space c c` | Compile C           |
| `Space c r` | Run C               |
| `Space p r` | Run Python          |

---

# 28. Keys My Configuration Overrides

A few custom mappings replace normal Neovim behavior.

| Key                  | My Configuration           |
| -------------------- | -------------------------- |
| `Tab`                | Next buffer                |
| `Shift-Tab`          | Previous buffer            |
| `Ctrl-h`             | Move left between windows  |
| `Ctrl-j`             | Move down between windows  |
| `Ctrl-k`             | Move up between windows    |
| `Ctrl-l`             | Move right between windows |
| `Esc` in Normal mode | Clear search highlighting  |

Inside the autocomplete menu:

| Key          | Action              |
| ------------ | ------------------- |
| `Ctrl-j`     | Next completion     |
| `Ctrl-k`     | Previous completion |
| `Enter`      | Accept completion   |
| `Ctrl-Space` | Open completion     |
| `Ctrl-e`     | Close completion    |

---

# 29. What I Should Memorize First

I **do not need to memorize this entire README**.

Start with:

| Key            | Meaning                 |
| -------------- | ----------------------- |
| `i`            | Start typing            |
| `Esc`          | Normal mode             |
| `h j k l`      | Move                    |
| `w`            | Next word               |
| `b`            | Previous word           |
| `dd`           | Delete line             |
| `yy`           | Copy line               |
| `p`            | Paste                   |
| `u`            | Undo                    |
| `Ctrl-r`       | Redo                    |
| `/text`        | Search                  |
| `:w`           | Save                    |
| `:q`           | Quit                    |
| `Space f f`    | Find file               |
| `Tab`          | Next open file          |
| `Shift-Tab`    | Previous open file      |
| `Ctrl-h/j/k/l` | Move between windows    |
| `gd`           | Go to definition        |
| `K`            | Show code documentation |
| `Space e`      | Show error              |

Then gradually learn the rest.

---

# 30. My Basic Workflow

For a C project:

```text
nvim .
```

Then:

```text
Space f f
    ↓
find main.c

edit code
    ↓
Space w
    ↓
Space c c
    ↓
Space c r
```

For multiple files:

```text
Space f f
    ↓
open bst.c

Space f f
    ↓
open bst.h

Tab / Shift-Tab
    ↓
switch between them
```

For navigating code:

```text
gd
    ↓
go to definition

K
    ↓
read documentation

Space e
    ↓
understand an error
```

For Python:

```text
nvim .
    ↓
Space f f
    ↓
program.py
    ↓
edit
    ↓
Space p r
```

The goal is not to memorize every Neovim command at once. Learn a few commands, use them repeatedly, and add more only when you actually need them.
