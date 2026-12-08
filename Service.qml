import QtQuick
import Quickshell
import Quickshell.Io 0.0 as Io
import "."

Item {
  id: root

  property bool qNoteLoaded: false
  readonly property var qNote: qNoteLoader.item

  QtObject {
    id: overlayStackService
    property string raisedModule: ""
  }

  function openQNote() {
    if (qNote) qNote.open()
    else qNoteLoaded = true
  }

  function closeQNote() {
    if (qNote) qNote.close()
  }

  function toggleQNote() {
    if (qNote) qNote.toggle()
    else qNoteLoaded = true
  }

  Component {
    id: qNoteComponent
    QNote { stackService: overlayStackService }
  }

  Loader {
    id: qNoteLoader
    active: root.qNoteLoaded
    sourceComponent: qNoteComponent
    onLoaded: item.open()
  }

  Io.IpcHandler {
    target: "zm-qnote"
    function open(): void { root.openQNote() }
    function close(): void { root.closeQNote() }
    function toggle(): string {
      root.toggleQNote()
      return root.qNote && (root.qNote.opened || root.qNote.openPending) ? "open" : "closed"
    }
  }
}
