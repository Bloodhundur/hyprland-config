import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import ".."

	Variants{
		model: Quickshell.screens
		PanelWindow {
			//why is ts so different from the documentation and the top.qml example???
			property var modelData
			screen: modelData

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
	}
