//@ pragma UseQApplication
import Quickshell
import QtQuick
import "Layers" as Lay

ShellRoot {
	Lay.Lock{
	}
	Lay.Background {
	}
  Lay.Cover{
  }
  Lay.Top {
  }
  Lay.Switcher{
  }


  // inhibit the reload popup
  Connections {
    function onReloadCompleted() {
      Quickshell.inhibitReloadPopup();
    }

    function onReloadFailed() {
      Quickshell.inhibitReloadPopup();
    }

    target: Quickshell
  }
}
