import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland
import Quickshell.Services.Pam
import ".."

WlSessionLock {
	id: lock
	locked: Theme.islocked


	WlSessionLockSurface {
		color: "#3B3B3B"


		Rectangle {
			anchors.horizontalCenter: parent.horizontalCenter
			width: parent.width/2.5
			height: parent.height/4
			y: parent.height/6
			color: "transparent"
			SystemClock {
				id: clock

				precision: SystemClock.Seconds
			}
			Text {
				anchors.fill: parent
				text: Qt.formatDateTime(clock.date, "hh:mm:ss\nyyyy-MM-dd")
				color: "white"
				font.pointSize:parent.height/5
				verticalAlignment: TextInput.AlignVCenter
				horizontalAlignment: TextInput.AlignHCenter

			}
		}

		Rectangle{
			width:parent.height/4
			height:width/12
			color: "black"
			border.color: "blue"
			border.width: 2

			anchors.horizontalCenter: parent.horizontalCenter
			y: parent.height/1.8

			TextInput {
				id: input
				anchors.fill: parent
				color: "red"

				focus: true

				padding:8
				echoMode: TextInput.Password

				verticalAlignment: TextInput.AlignVCenter

				onAccepted: function(){
					input.readOnly = true
					pamlock.respond(text)
				}

			}
		}
		PamContext {
			id: pamlock
			active: Theme.islocked
			onCompleted: function(result){
				if (result == PamResult.Success){
					Theme.islocked = false
				}
				else {
					input.text = ""
					input.readOnly = false
					pamlock.active = true

				}
			}
		}
	}
}
