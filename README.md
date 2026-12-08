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

Press **Super+Alt+N** to switch the saved panel side without opening QNote.

When QNote is open, use **Up** and **Down** to select a note, **Enter** to edit
the selected note, and **Page Up** or **Page Down** to scroll through the list.
Hover over a note to pin it; pinned notes stay at the top of the list.
Use the ↔ button in the panel header to move QNote between the left and right
side of the screen. The chosen side is saved in
`~/.config/omarchy/qnote-settings.json`.
