import QtQuick
import QtQuick.Effects
import qs.Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "io.github.mohiitp.essentials"
  readonly property bool opened: panelLoader.item ? panelLoader.item.opened === true : false
  readonly property bool popoutSwitchClosing: panelLoader.item ? panelLoader.item.popoutSwitchClosing === true : false
  implicitWidth: root.vertical ? root.barSize : button.implicitWidth
  implicitHeight: root.vertical ? button.implicitHeight : root.barSize

  function injectPanel() {
    var target = panelLoader.item
    if (!target) return
    target.bar = root.bar
    target.settings = root.settings
    target.anchorItem = button
    target.hostWidget = root
  }
  function open() { if (panelLoader.item) panelLoader.item.open() }
  function close() { if (panelLoader.item) panelLoader.item.close() }
  function toggle() { if (panelLoader.item) panelLoader.item.toggle() }
  function closeForPopoutSwitch() { if (panelLoader.item) panelLoader.item.closeForPopoutSwitch() }
  onBarChanged: injectPanel()
  onSettingsChanged: injectPanel()

  Loader {
    id: panelLoader
    active: true
    visible: false
    source: Qt.resolvedUrl("Panel.qml")
    onLoaded: { root.injectPanel(); Qt.callLater(root.injectPanel) }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: ""
    tooltipText: "Essentials"
    slotSize: Math.max(Style.bar.iconSlot, Style.space(28))
    opticalSize: Style.space(26)
    iconComponent: Component {
      Item {
        Image {
          id: svgIcon
          anchors.fill: parent
          source: Qt.resolvedUrl("icon.svg")
          sourceSize.width: Math.round(width * 2)
          sourceSize.height: Math.round(height * 2)
          fillMode: Image.PreserveAspectFit
          visible: false
          layer.enabled: true
        }
        Rectangle {
          anchors.fill: svgIcon
          color: button.foreground
          layer.enabled: true
          layer.effect: MultiEffect {
            maskEnabled: true
            maskSource: svgIcon
            maskThresholdMin: 0.5
            maskSpreadAtMin: 1.0
          }
        }
      }
    }
    onPressed: function(button) { if (button === Qt.LeftButton) root.toggle() }
  }
}
