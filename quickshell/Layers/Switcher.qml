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

	ListModel {
		id: modeltest
	}

	Process {
		id: streamline_later_please
		running: true
		workingDirectory: Quickshell.shellDir
		command: ["sh", "-c", "ls -1 ./Backgrounds/"]
		stdout: StdioCollector {
			onStreamFinished: {
				//%0A is the newline terminator fyi
				//actually for some dumbass reason its \n as i expected orignally bu teh stupid ass terminal outputs %0A wtf man
				let output = this.text

				let started = false

				while (output.indexOf("\n") !== -1) {

					const newstring = output.slice(0,output.indexOf("\n"))
					output = output.slice(output.indexOf("\n")+1)
					modeltest.append({"sourcetest":"../Backgrounds/" + newstring.trim()})
					if (!started) {
						started = "../Backgrounds/" + newstring.trim()
					}
					if (output.indexOf("\n") == -1){
						modeltest.append({"sourcetest": started})
						modeltest.insert(0,{"sourcetest":"../Backgrounds/" + newstring.trim()})
					}
				}
			}
		}
	}

	/*Process {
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
	}*/

	onVisibleChanged: {
		if (Theme.isVisible == false) {
		//i have no idea why the index needs to be inverted but it does so wtvr idc atp	
		Theme.current_background = modeltest.get(switchera.cool).sourcetest
		}
	}


	Process {
		running: true
		workingDirectory: Quickshell.shellDir
		command: ["sh", "-c", "ls -1 ./Backgrounds/ | wc -l"]
		stdout: StdioCollector {
			onStreamFinished: {
				switchera.max_amount = parseInt(this.text, 10)+2
			}
		}
	}
		function increment_cool(x: int) {
			//if out of bounds upper limit
			if (switchera.cool+x >= switchera.max_amount-1) {
				switchera.cool = 1
			}
			//same shit but if bounds lower limit
			else if (switchera.cool+x <= 0) {
				switchera.cool = switchera.max_amount-2
			}
			//otherwise we apply this shit normally this makes a ring type thingy
			else {
				switchera.cool +=x
			}

		}

		Rectangle{
			implicitWidth:850;
			implicitHeight:450;
			color: "red"

			Keys.onLeftPressed:  increment_cool(-1)
			Keys.onRightPressed: increment_cool(1) 
			focus: true

				Repeater {
					model: modeltest

					Rectangle {
						x: (index - switchera.cool + 1)*850/3
						width: parent.width/3
						height: parent.height
						border.color: focus ? "#0000FF" : "#FF0000"
						color: "black"
						Image{
							source: sourcetest
							anchors.fill: parent
						}
					}
				}
		}
	}
