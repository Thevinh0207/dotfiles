# Keybinds

Super = Windows key. Space = Neovim leader.

## Hyprland: apps and windows

| Key                      | What it does                                |
| ------------------------ | ------------------------------------------- |
| Super + Q                | Open terminal (kitty)                       |
| Super + K                | App launcher (wofi)                         |
| Super + E                | File manager (yazi)                         |
| Super + C                | Close the focused window                    |
| Super + V                | Toggle floating                             |
| Super + J                | Flip the split (side by side / stacked)     |
| Super + Shift + F        | Maximize (bar and gaps stay)                |
| Super + arrows           | Move focus                                  |
| Super + left-click drag  | Move a window                               |
| Super + right-click drag | Resize a window                             |
| Super + G                | Turn into a tab group / ungroup             |
| Alt + Tab                | Next window, or next tab in a group         |
| Alt + Shift + Tab        | Previous window, or previous tab in a group |

## Hyprland: workspaces

| Key                    | What it does                         |
| ---------------------- | ------------------------------------ |
| Super + 1 to 0         | Go to workspace 1 to 10              |
| Super + Shift + 1 to 0 | Move window to workspace 1 to 10     |
| Super + Tab            | Next workspace                       |
| Super + Backspace      | Previous workspace                   |
| Super + N              | New empty workspace                  |
| Super + Shift + N      | Move window to a new empty workspace |
| Super + X              | Close the workspace (asks first)     |
| Super + Shift + X      | Force close the workspace            |
| Super + S              | Show or hide the scratchpad          |
| Super + Shift + S      | Move window to the scratchpad        |
| Super + mouse scroll   | Scroll through workspaces            |
| 3-finger swipe         | Switch workspaces                    |

## System

| Key                     | What it does                      |
| ----------------------- | --------------------------------- |
| Super + M               | Quick panel                       |
| Super + /               | Show this keybind list            |
| Super + L               | Lock screen                       |
| Super + Shift + Delete  | Log out of Hyprland               |
| Super + B               | Peek the bar                      |
| Super + Shift + B       | Restart the bar                   |
| Super + O               | Cycle power mode                  |
| Super + Shift + P       | Toggle the 80% charge limit       |
| Super + I               | Toggle night light                |
| Super + W               | Next wallpaper                    |
| Volume / mute keys      | Volume, with popup                |
| Brightness keys         | Brightness, with popup            |
| Media keys              | Play/pause, next, previous        |
| XM5 double tap / swipes | Play/pause, next/previous, volume |

## Quick panel

| Key                             | What it does                |
| ------------------------------- | --------------------------- |
| Tab / Shift + Tab               | Move between items          |
| Enter or Space                  | Press the focused item      |
| Right arrow on WiFi / Bluetooth | Open its page               |
| Left / Right on a slider        | Adjust by 5%                |
| Esc                             | Back to main page, or close |
| Delete on a device / network    | Forget it                   |
| Right-click a device / network  | Forget it                   |

## Lock screen

| Key                   | What it does                     |
| --------------------- | -------------------------------- |
| Move mouse / any key  | Wake (clock and password appear) |
| Type password + Enter | Unlock                           |
| Esc                   | Clear password and hide          |
| Bottom-right buttons  | Sleep, Restart, Power off        |

## Kitty

| Key                  | What it does                     |
| -------------------- | -------------------------------- |
| Ctrl + = / Ctrl + -  | Zoom in / out                    |
| Ctrl + 0             | Reset zoom                       |
| Ctrl + Shift + C / V | Copy / paste                     |
| Ctrl + Shift + F5    | Reload config                    |
| Ctrl + Shift + F6    | Config debug screen (q to leave) |

## Terminal (zsh)

| Key / command         | What it does                                     |
| --------------------- | ------------------------------------------------ |
| Ctrl + Backspace      | Delete word before cursor                        |
| Ctrl + Delete         | Delete word after cursor                         |
| Ctrl + W              | Delete word before cursor                        |
| Ctrl + U / Ctrl + K   | Delete everything before / after cursor          |
| Ctrl + C              | Stop the running command                         |
| Right arrow           | Accept the grey suggestion                       |
| Tab                   | Completion menu (arrows to pick)                 |
| Esc                   | Vim normal mode (i to type again)                |
| z name                | Jump to a folder (zoxide)                        |
| y                     | Open yazi, stay in its folder on quit            |
| start-localhost       | php -S localhost:8080 -t public public/index.php |
| pgstart / pgstop      | Start / stop PostgreSQL                          |
| mdbstart / mdbstop    | Start / stop MariaDB                             |
| dbstatus              | Which databases are running                      |
| pwd \| wl-copy        | Copy the current path                            |

## tmux (prefix = Ctrl + b, then the key)

| Key                 | What it does                  |
| ------------------- | ----------------------------- |
| c                   | New window                    |
| 1 to 9              | Go to window                  |
| ,                   | Rename window                 |
| $                   | Rename session                |
| %                   | Split side by side            |
| "                   | Split top / bottom            |
| arrows              | Move between panes            |
| z                   | Zoom a pane (again to unzoom) |
| x                   | Close pane                    |
| d                   | Detach (keeps running)        |
| [                   | Scroll mode (q to exit)       |
| tmux new -s name    | New session                   |
| tmux attach -t name | Back to a session             |
| tmux ls             | List sessions                 |

## Yazi

| Key                     | What it does                                   |
| ----------------------- | ---------------------------------------------- |
| h / j / k / l or arrows | Up a folder / down / up / into                 |
| Enter                   | Open                                           |
| gg / G                  | Top / bottom                                   |
| z                       | Jump with zoxide                               |
| /                       | Search                                         |
| Space                   | Select                                         |
| a                       | New file (end with / for a folder)             |
| r                       | Rename                                         |
| y / x / p               | Copy / cut / paste (keeps both if name exists) |
| P                       | Paste and overwrite                            |
| d / D                   | Trash / delete permanently                     |
| .                       | Show or hide hidden files                      |
| ~                       | All keys                                       |
| q                       | Quit                                           |

## Zathura (PDF)

| Key   | What it does |
| ----- | ------------ |
| j / k | Scroll       |
| + / - | Zoom         |
| /     | Search       |
| q     | Quit         |

## Neovim: getting around

| Key           | What it does                   |
| ------------- | ------------------------------ |
| Space ff      | Find files                     |
| Space fg      | Search text in project         |
| Space fb      | Open files                     |
| Space fh      | Help                           |
| Space fs      | Functions in this file         |
| Space fS      | Functions in the project       |
| Shift + L / H | Next / previous tab            |
| Ctrl + W      | Close tab                      |
| Space e       | Show or hide file tree         |
| H (in tree)   | Show or hide hidden files      |
| a (in tree)   | New file / folder              |
| Space o       | File outline                   |
| Space ;       | Pick a breadcrumb              |
| Space j       | Flash jump (2 letters + label) |
| Space J       | Flash select code block        |
| Ctrl + o      | Jump back                      |
| Space cd or - | Open folder in Oil             |

## Neovim: Harpoon

| Key                 | What it does        |
| ------------------- | ------------------- |
| Space a             | Pin file            |
| Ctrl + e            | Pin menu            |
| Space fl            | Pins in Telescope   |
| Ctrl + n / Ctrl + p | Next / previous pin |

## Neovim: Oil

| Key   | What it does |
| ----- | ------------ |
| Enter | Open         |
| -     | Up a folder  |
| %     | New file     |
| d     | New folder   |
| D     | Delete       |
| R     | Rename       |

## Neovim: code

| Key                 | What it does             |
| ------------------- | ------------------------ |
| gd                  | Go to definition         |
| Shift + K           | Type and docs popup      |
| grr or Ctrl + click | All references           |
| grn                 | Rename everywhere        |
| gra                 | Code actions             |
| [d / ]d             | Previous / next error    |
| Space d             | Full error message       |
| Space xx / Space xb | Errors in project / file |
| Space ih            | Toggle inline type hints |
| Space f             | Format file              |

## Neovim: autocomplete (insert mode)

| Key                           | What it does                  |
| ----------------------------- | ----------------------------- |
| Tab or Enter                  | Accept                        |
| Ctrl + n / Ctrl + p or arrows | Move through suggestions      |
| Ctrl + e                      | Close popup                   |
| Ctrl + Space                  | Open popup                    |
| Tab (in a snippet)            | Next spot to fill             |
| Tab (no popup)                | Jump out of quotes / brackets |
| Shift + Tab                   | Jump back in                  |

## Neovim: entering insert mode

| Key     | Where                      |
| ------- | -------------------------- |
| i / a   | Before / after cursor      |
| I / A   | First letter / end of line |
| o / O   | New line below / above     |
| S or cc | Clear line, keep indent    |
| C       | Delete to end of line      |

## Neovim: editing

| Key                                | What it does                                |
| ---------------------------------- | ------------------------------------------- |
| Shift + arrows                     | Select                                      |
| Ctrl + Shift + left / right        | Select by word                              |
| " ' ` ( [ { on a selection         | Wrap it                                     |
| ysiw" / cs"' / ds"                 | Add / change / remove surround              |
| Alt + Up / Down                    | Move line up / down                         |
| Ctrl + /                           | Comment / uncomment                         |
| u / Ctrl + r                       | Undo / redo                                 |
| Ctrl + Backspace / Delete (insert) | Delete word before / after                  |
| Esc                                | Clear search highlight                      |
| vaf / vif                          | Select function / its body                  |
| vac / vic                          | Select class / its body                     |
| vaa / via                          | Select argument                             |
| cif / daf / yac                    | Rewrite body / delete function / copy class |

## Neovim: PHP (insert mode)

| Key              | Types   |
| ---------------- | ------- |
| Alt + Shift + P  | =>      |
| Ctrl + Shift + J | $this-> |
| Ctrl + Shift + K | ->      |
| Ctrl + Shift + L | <?php   |
| Shift + Enter    | $       |
| Shift + Space    | _       |

## Neovim: tools

| Key                     | What it does                           |
| ----------------------- | -------------------------------------- |
| Space gg                | lazygit                                |
| Ctrl + \                | Floating terminal                      |
| Space sr                | Find and replace in project            |
| Space qs / Space ql     | Restore project / last session         |
| Space u                 | Undo tree                              |
| Space td                | TODO comments                          |
| Space mp                | Toggle markdown preview                |
| ]h / [h                 | Next / previous git change             |
| Space hp / hs / hr / hb | Preview / stage / reset / blame change |

## lazygit

| Key                        | What it does            |
| -------------------------- | ----------------------- |
| Space                      | Stage / unstage file    |
| c                          | Commit                  |
| P / p                      | Push / pull             |
| Enter on a conflicted file | Open conflicts          |
| Left / Right               | Pick yours / theirs     |
| Space / b                  | Keep chosen / keep both |
| q                          | Quit                    |
| ?                          | All keys                |

## Neovim: commands

| Command                 | What it does                    |
| ----------------------- | ------------------------------- |
| :w                      | Save                            |
| :wqa                    | Save all and quit               |
| :qa / :qa!              | Quit all / without saving       |
| :bd!                    | Close tab without saving        |
| :Lazy sync              | Install / update plugins        |
| :Mason                  | Language servers and formatters |
| :checkhealth vim.lsp    | Attached language servers       |
| :let @+ = expand('%:p') | Copy current file path          |

## Neovim: swap file warning

| Key | When                                      |
| --- | ----------------------------------------- |
| R   | Recover unsaved edits, then :w            |
| D   | Delete the swap (file is NEWER than swap) |
| Q   | Quit, check if another Neovim has it open |

## LeetCode (nvim leetcode.nvim)

| Command              | What it does           |
| -------------------- | ---------------------- |
| :Leet list           | Browse problems        |
| :Leet daily / random | Daily / random problem |
| :Leet run            | Run example tests      |
| :Leet submit         | Submit                 |
| :Leet desc           | Toggle description     |
| :Leet lang           | Switch language        |
