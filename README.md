# .dotfiles

## Try the bspwm desktop in a NixOS VM

From this directory on an x86-64 Linux host with Nix and a graphical session:

```sh
nix --extra-experimental-features 'nix-command flakes' run .
```

The first run downloads the VM dependencies and opens a QEMU window. It logs
in as `demo`. An empty desktop is expected: press **Alt+Return** twice to open
two Ghostty terminals. Use **Alt+h/l** to focus left/right, **Alt+Shift+h/l**
to swap, **Alt+Shift+2** to send the focused window to desktop 2, and **Alt+2**
to follow it. **Alt+d** opens Rofi. See `nixos/sxhkdrc` for all bindings.

Shut down with `systemctl poweroff` inside the guest. Guest changes persist in
`bspwm-vm.qcow2` in the launch directory; remove it while the VM is stopped to
start fresh.
