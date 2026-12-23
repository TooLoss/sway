Sway Config
===

Personal Sway configuration with random wallpapers (`swaybg`) and dynamic color
schemes (`wallust`) applied to Sway window borders, `swaybar`, and `foot`
terminal.

## Requirements

Install these packages (Arch Linux):

- **pacman:** `sway`, `swaybg`, `foot`, `fish`
- **AUR:** `wallust`

## Directory Structure

```text
~/.config/sway/
├── config                          # Main Sway config
├── random-wal.sh                   # Picks a random wallpaper, runs wallust, restarts swaybg
├── colors-sway                     # [Generated, gitignored] Sway color variables
├── colors-foot.ini                 # [Generated, gitignored] Foot color scheme
├── .gitignore
├── README.md
└── wallust/
    ├── wallust.toml                # Wallust settings & template targets
    └── templates/
        ├── colors-sway             # Template for Sway borders & swaybar
        └── colors-foot.ini         # Template for Foot terminal

```

## Where to put wallpapers ?

Put your image files (.jpg, .jpeg, .png, .webp) in:

```
~/.local/share/wallpapers/
```

Subfolders are supported (the script uses find).

## Updates absolute paths

Replace `/home/bilele` with your actual home directory in these 3 files
- `~/.config/sway/config`
- `~/.config/sway/wallust/wallust.toml`
- `~/.config/foot/foot.ini`

## Usage

**Generate colors & set wallpaper once**

```sh
chmod +x ~/.config/sway/random-wal.sh
~/.config/sway/random-wal.sh
```

**Generate colors, set wallpaper, and reload Sway borders/bar immediately**

```sh
~/.config/sway/random-wal.sh --reload
```
