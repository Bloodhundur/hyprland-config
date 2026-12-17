import QtQuick
import Quickshell
import Quickshell.Wayland
import ".."

PanelWindow {

	WlrLayershell.layer: WlrLayer.Bottom
	exclusionMode: ExclusionMode.Ignore
	color: "black"
	anchors {
		left: true
		right: true
		top: true
		bottom: true
	}

	Image {
		anchors.fill : parent
		fillMode: Image.Stretch
		source: Theme.current_background
	}
}
