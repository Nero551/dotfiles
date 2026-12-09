# mtp.yazi

A small Linux-only Yazi plugin for mounting, unmounting, and jumping to Android MTP devices through GVFS.

## Requirements
### Arch
```sh
sudo pacman -S gvfs gvfs-mtp android-udev
```

## Installation

```sh
ya pkg add Nero551/mtp-mount.yazi
```

## Keybindings

Add to `~/.config/yazi/keymap.toml`:

```toml
[[mgr.prepend_keymap]]
on = ["P", "m"]
run = "plugin mtp mount"
desc = "Mount MTP device"

[[mgr.prepend_keymap]]
on = ["P", "u"]
run = "plugin mtp unmount"
desc = "Unmount MTP device"

[[mgr.prepend_keymap]]
on = ["P", "j"]
run = "plugin mtp jump"
desc = "Jump to MTP device"
```
