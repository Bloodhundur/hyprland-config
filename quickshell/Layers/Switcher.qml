import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import ".."

PanelWindow {
	//mili city blue is so fucking peak

	//start at one cause sed starts at 1
	property int cool: 1
	property int max_amount: 0
	id: switchera

	implicitWidth:850;
	implicitHeight:450;

	focusable: true
	visible: Theme.bgToggle;

	Process {
		id: streamline_later_please
		running: false
		workingDirectory: Quickshell.shellDir
		command: ["sh", "-c", `ls -1 ./Backgrounds/ | sed -n '${switchera.cool}p'`]
		stdout: StdioCollector {
			onStreamFinished: {
				Theme.current_background = "../Backgrounds/" + this.text.trim()
				switch_background.running = false
			}
		}
	}

	Process {
		id: switch_background
		running: false
		workingDirectory: Quickshell.shellDir
		command: ["sh", "-c", `ls -1 ./Backgrounds/ | sed -n '${switchera.cool}p'`]
		stdout: StdioCollector {
			onStreamFinished: {
				Theme.current_background = "../Backgrounds/" + this.text.trim()
				switch_background.running = false
			}
		}
	}

	onVisibleChanged: {
		if (Theme.isVisible == false) {
			
			switch_background.running = true
		}
	}


	Process {
		running: true
		workingDirectory: Quickshell.shellDir
		command: ["sh", "-c", "ls -1 ./Backgrounds/ | wc -l"]
		stdout: StdioCollector {
			onStreamFinished: {
				switchera.max_amount = parseInt(this.text, 10)
			}
		}
	}
		function increment_cool(x: int) {
			//if out of bounds upper limit
			if (switchera.cool+x >= switchera.max_amount+1) {
				switchera.cool = 1
			}
			//same shit but if bounds lower limit
			else if (switchera.cool+x <= 0) {
				switchera.cool = switchera.max_amount
			}
			//otherwise we apply this shit normally this makes a ring type thingy
			else {
				switchera.cool +=x
			}
		}

		Rectangle{
			implicitWidth:850;
			implicitHeight:450;
			x: switchera.cool*850/3
			color: "red"

			Keys.onLeftPressed:  increment_cool(1)
			Keys.onRightPressed: increment_cool(-1) 
			focus: true

			RowLayout {

				anchors.fill: parent
				spacing: 6



				Repeater {
					model:max_amount

					Rectangle {
						width: parent.width/3
						height: parent.height
						border.color: focus ? "#0000FF" : "#FF0000"
						color: "black"
						Image{
							source: "../Backgrounds/moyai.png"
							anchors.fill: parent
						}
					}
				}
			}
		}
	}
