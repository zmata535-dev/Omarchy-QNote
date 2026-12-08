# QNote

A standalone Omarchy shell plugin for the QNote sticky notes panel. It includes
the QNote panel and a bar widget that opens or closes it. Notes continue to use
`~/.config/omarchy/qnotes.json`, so existing QNote notes remain
available.

Install the plugin in `~/.config/omarchy/plugins/zm-qnote`, enable it in
`~/.config/omarchy/shell.json`, and place its bar widget with:

```sh
omarchy plugin enable zm-qnote
omarchy bar put zm-qnote --section right
```

The panel can also be controlled from the command line:

```sh
omarchy-shell zm-qnote toggle
```

## Suggested Hyprland keybindings

Add these to `~/.config/hypr/bindings.lua` to open QNote with **Super+N** and
switch its saved side with **Super+Alt+N**:

```lua
o.rebind("SUPER + N", "QNote", "omarchy-shell zm-qnote toggle")
o.bind("SUPER + ALT + N", "Toggle QNote side", "omarchy-shell zm-qnote toggleSide")
```

When QNote is open, use **Up** and **Down** to select a note, **Ctrl+Tab** to
move keyboard focus to the next focusable control, and **Shift+Tab** to move it
to the previous focusable control, such as a note's text box. Use **Enter** to
edit the selected note, **Page Up** or **Page Down** to scroll through the list,
and **Escape** to close QNote.
Hover over a note to pin it; pinned notes stay at the top of the list.
Use the ↔ button in the panel header to move QNote between the left and right
side of the screen. The chosen side, selected note, and list scroll position are
saved in `~/.config/omarchy/qnote-settings.json` and restored when QNote opens.
