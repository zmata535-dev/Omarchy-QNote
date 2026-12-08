import QtQuick
import Quickshell
import Quickshell.Io 0.0 as Io
import "."

Item {
  id: root

  property bool qNoteLoaded: false
  property bool unloadPending: false
  property bool noteOnRight: true
  readonly property var qNote: qNoteLoader.item
  readonly property string placementPath: Quickshell.env("HOME") + "/.config/omarchy/qnote-settings.json"

  function restorePlacement(raw) {
    try {
      const saved = JSON.parse(String(raw || "{}"))
      if (saved && typeof saved.noteOnRight === "boolean") noteOnRight = saved.noteOnRight
    } catch (error) {
      console.warn("QNote could not read saved placement:", error)
    }
  }

  function toggleQNoteSide() {
    noteOnRight = !noteOnRight
    placementFile.setText(JSON.stringify({ noteOnRight: noteOnRight }, null, 2) + "\n")
  }

  QtObject {
    id: overlayStackService
    property string raisedModule: ""
  }

  function openQNote() {
    unloadPending = false
    unloadFallback.stop()
    if (qNote) qNote.open()
    else qNoteLoaded = true
  }

  function closeQNote() {
    unloadPending = false
    unloadFallback.stop()
    if (qNote) {
      qNote.close()
      unloadClosedQNote()
    }
    else qNoteLoaded = false
  }

  function toggleQNote() {
    unloadPending = false
    unloadFallback.stop()
    if (qNote) qNote.toggle()
    else qNoteLoaded = !qNoteLoaded
  }

  function unloadClosedQNote() {
    Qt.callLater(function() {
      if (!root.qNote || root.qNote.opened || root.qNote.openPending || root.qNote.closing) {
        if (root.qNote && (root.qNote.opened || root.qNote.openPending)) root.unloadPending = false
        return
      }
      if (root.unloadPending) return
      root.unloadPending = true
      unloadFallback.start()
      root.qNote.flushNotesSave()
    })
  }

  function finishQNoteUnload() {
    if (!unloadPending || !qNote || qNote.opened || qNote.openPending || qNote.closing) return
    unloadPending = false
    unloadFallback.stop()
    qNoteLoaded = false
  }

  Component {
    id: qNoteComponent
    QNote {
      stackService: overlayStackService
      placementService: root
    }
  }

  Io.FileView {
    id: placementFile
    path: root.placementPath
    watchChanges: false
    printErrors: false
    blockLoading: true
    onLoaded: root.restorePlacement(text())
    onLoadFailed: {}
    onSaveFailed: function(error) { console.warn("QNote could not save placement:", error) }
  }

  Loader {
    id: qNoteLoader
    active: root.qNoteLoaded
    sourceComponent: qNoteComponent
    onLoaded: item.open()
  }

  Connections {
    target: root.qNote
    function onOpenedChanged() { root.unloadClosedQNote() }
    function onOpenPendingChanged() { root.unloadClosedQNote() }
    function onClosingChanged() { root.unloadClosedQNote() }
    function onNotesSaved() { root.finishQNoteUnload() }
    function onNotesSaveFailed(error) {
      if (!root.unloadPending) return
      root.unloadPending = false
      unloadFallback.stop()
      console.warn("QNote stayed loaded because its notes could not be saved:", error)
    }
  }

  Timer {
    id: unloadFallback
    interval: 1200
    repeat: false
    onTriggered: root.finishQNoteUnload()
  }

  Io.IpcHandler {
    target: "zm-qnote"
    function open(): void { root.openQNote() }
    function close(): void { root.closeQNote() }
    function toggleSide(): void { root.toggleQNoteSide() }
    function toggle(): string {
      root.toggleQNote()
      return root.qNote && (root.qNote.opened || root.qNote.openPending) ? "open" : "closed"
    }
  }
}
