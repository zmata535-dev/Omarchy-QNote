# QNote

A standalone Omarchy shell plugin for the QNote sticky notes panel. It includes
the QNote panel and a bar widget that opens or closes it. Notes continue to use
`~/.config/omarchy/column-control-notes.json`, so existing QNote notes remain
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
