import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import MultiLink 1.0

ApplicationWindow {
    id: root
    visible: true
    width: 1040
    height: 760
    minimumWidth: 480
    minimumHeight: 400
    title: "MultiLink"

    // Estado del tema (false=light, true=dark). Theme es la única fuente de verdad.
    property bool isDark: false
    onIsDarkChanged: Theme.isDark = isDark
    Component.onCompleted: Theme.isDark = isDark

    // Alias de conveniencia sobre la paleta centralizada en Theme.qml
    readonly property color colorBackground:      Theme.background
    readonly property color colorSurface:         Theme.surface
    readonly property color colorSurfaceAlt:      Theme.surfaceAlt
    readonly property color colorBorder:          Theme.border
    readonly property color colorTextPrimary:     Theme.textPrimary
    readonly property color colorTextSecondary:   Theme.textSecondary
    readonly property color colorTextMuted:       Theme.textMuted
    readonly property color colorAccentLocal:     Theme.accentLocal
    readonly property color colorAccentRemote:    Theme.accentRemote
    readonly property color colorAccentWarning:   Theme.accentWarning
    readonly property color colorAccentError:     Theme.accentError
    readonly property color colorBubbleUser:      Theme.bubbleUser
    readonly property color colorBubbleAssistant: Theme.bubbleAssistant
    readonly property color colorBubbleThinking:  Theme.bubbleThinking
    readonly property color colorBubbleThinkingText: Theme.bubbleThinkingText
    readonly property color colorCodeBackground:  Theme.codeBackground
    readonly property color colorCodeBorder:      Theme.codeBorder
    readonly property color colorCodeText:        Theme.codeText
    readonly property color colorCodeLanguage:    Theme.codeLanguage
    readonly property color colorInputBackground: Theme.inputBackground
    readonly property color colorHoverOverlay:    Theme.hoverOverlay

    // Fondo de la ventana según tema
    color: colorBackground

    readonly property string providerScope: chatController ? chatController.providerScope : ""
    readonly property string providerHealth: chatController ? chatController.providerHealth : ""
    readonly property color providerStatusColor: providerHealth === "available"
        ? Theme.accentLocal
        : (providerHealth === "starting" ? Theme.accentWarning : Theme.accentError)

    // Paleta de controles estándar (Button, TextField, ComboBox, Dialog...)
    palette.window: Theme.background
    palette.windowText: Theme.textPrimary
    palette.base: Theme.surface
    palette.alternateBase: Theme.surfaceAlt
    palette.text: Theme.textPrimary
    palette.placeholderText: Theme.textMuted
    palette.button: Theme.surfaceAlt
    palette.buttonText: Theme.textPrimary
    palette.brightText: Theme.isDark ? "#FFFFFF" : "#000000"
    palette.highlight: Theme.accentRemote
    palette.highlightedText: Theme.isDark ? "#0B1220" : "#FFFFFF"
    palette.toolTipBase: Theme.surface
    palette.toolTipText: Theme.textPrimary
    palette.mid: Theme.border
    palette.dark: Theme.border

    header: ToolBar {
        implicitHeight: Math.max(46, tabLayout.implicitHeight + 14)

        background: Rectangle {
            color: Theme.surface
            Rectangle {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                height: 1
                color: Theme.border
            }
        }

        RowLayout {
            id: tabLayout
            anchors.fill: parent
            anchors.leftMargin: 12
            anchors.rightMargin: 10
            spacing: 8

            Rectangle {
                width: 4
                height: 24
                radius: 2
                color: Theme.accentRemote
            }
            Label {
                text: "MultiLink"
                font.bold: true
                color: colorTextPrimary
                font.pixelSize: Math.max(14, Math.min(18, root.width * 0.018))
            }

            Item { Layout.fillWidth: true }

            RowLayout {
                visible: root.width >= 560
                spacing: 6
                Rectangle {
                    width: 8
                    height: 8
                    radius: 4
                    color: root.providerStatusColor
                }
                Label {
                    text: root.providerScope
                    visible: text.length > 0
                    color: Theme.textSecondary
                    font.pixelSize: 12
                    font.bold: true
                }
                Label {
                    text: root.providerHealth === "available"
                          ? "Activo"
                          : (root.providerHealth === "starting" ? "Iniciando" : "Sin conexión")
                    color: Theme.textSecondary
                    font.pixelSize: 12
                }
            }

            // Toggle de tema
            Button {
                text: root.isDark ? "☀️ Claro" : "🌙 Oscuro"
                flat: true
                onClicked: {
                    root.isDark = !root.isDark
                    // Persistir en config via bridge
                    if (chatController) chatController.setThemeDark(root.isDark)
                }
            }

            TabBar {
                id: topTabs
                currentIndex: pages.currentIndex
                Layout.minimumWidth: implicitWidth
                background: Rectangle { color: "transparent" }
                TabButton {
                    text: "Chat"
                    implicitWidth: 64
                }
                TabButton {
                    text: "Opciones"
                    implicitWidth: 104
                    leftPadding: 14
                    rightPadding: 14
                }
                TabButton {
                    text: "Stats"
                    implicitWidth: 64
                }
            }
        }
    }

    StackLayout {
        id: pages
        anchors.fill: parent
        currentIndex: topTabs.currentIndex

        ChatView {
            controller: chatController
            colorBackground: root.colorBackground
            colorSurface: root.colorSurface
            colorBorder: root.colorBorder
            colorTextPrimary: root.colorTextPrimary
            colorTextSecondary: root.colorTextSecondary
            colorLocal: root.colorAccentLocal
            colorRemote: root.colorAccentRemote
            colorWarning: root.colorAccentWarning
            colorError: root.colorAccentError
            colorBubbleUser: root.colorBubbleUser
            colorBubbleAssistant: root.colorBubbleAssistant
            colorBubbleThinking: root.colorBubbleThinking
            colorBubbleThinkingText: root.colorBubbleThinkingText
            colorCodeBackground: root.colorCodeBackground
            colorCodeBorder: root.colorCodeBorder
            colorCodeText: root.colorCodeText
            colorCodeLanguage: root.colorCodeLanguage
            colorInputBackground: root.colorInputBackground
            colorHoverOverlay: root.colorHoverOverlay
        }

        Loader {
            active: topTabs.currentIndex === 1
            sourceComponent: Settings {
                controller: chatController
            }
        }

        Loader {
            active: topTabs.currentIndex === 2
            sourceComponent: StatsView {
                controller: chatController
                colorBackground: root.colorBackground
                colorSurface: root.colorSurface
                colorSurfaceAlt: root.colorSurfaceAlt
                colorBorder: root.colorBorder
                colorTextPrimary: root.colorTextPrimary
                colorTextSecondary: root.colorTextSecondary
                colorTextMuted: root.colorTextMuted
                colorAccentLocal: root.colorAccentLocal
                colorAccentRemote: root.colorAccentRemote
                colorAccentWarning: root.colorAccentWarning
                colorAccentError: root.colorAccentError
            }
        }
    }
}
