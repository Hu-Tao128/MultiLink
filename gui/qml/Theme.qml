pragma Singleton
import QtQuick

QtObject {
    id: theme

    // false = light, true = dark — Main.qml lo mantiene sincronizado
    property bool isDark: false

    // ─── Colores semánticos ─────────────────────────────────────────
    readonly property color background:      isDark ? "#1A1A2E" : "#F5F6F7"
    readonly property color surface:         isDark ? "#16213E" : "#FFFFFF"
    readonly property color surfaceAlt:      isDark ? "#0F3460" : "#F0F0F0"
    readonly property color border:          isDark ? "#2A2A4A" : "#DADDE1"
    readonly property color textPrimary:     isDark ? "#EAEAEA" : "#1E1E1E"
    readonly property color textSecondary:   isDark ? "#A8AEC0" : "#5F6368"
    readonly property color textMuted:       isDark ? "#7C86A2" : "#80868B"

    // Acentos por contexto
    readonly property color accentLocal:     isDark ? "#4CAF50" : "#2E7D32"
    readonly property color accentRemote:    isDark ? "#64B5F6" : "#1565C0"
    readonly property color accentWarning:   isDark ? "#FFB74D" : "#ED6C02"
    readonly property color accentError:     isDark ? "#EF5350" : "#C62828"

    // Burbujas de chat
    readonly property color bubbleUser:      isDark ? "#1B5E20" : "#E8F5E9"
    readonly property color bubbleUserBorder: isDark ? "#2E7D32" : "#BFE3C3"
    readonly property color bubbleAssistant: isDark ? "#16213E" : "#FFFFFF"
    readonly property color bubbleAssistantBorder: isDark ? "#2A2A4A" : "#E3E7EC"
    readonly property color bubbleThinking:  isDark ? "#37474F" : "#ECEFF1"
    readonly property color bubbleThinkingText: isDark ? "#B0BEC5" : "#455A64"

    // Bloques de código (adaptados a cada tema para mantener contraste)
    readonly property color codeBackground:  isDark ? "#0F1B2D" : "#F6F8FA"
    readonly property color codeBorder:      isDark ? "#2F4058" : "#D0D7DE"
    readonly property color codeText:        isDark ? "#E6EDF3" : "#24292F"
    readonly property color codeLanguage:    isDark ? "#79C0FF" : "#0969DA"
    readonly property color codeButtonBackground: isDark ? "#1E3048" : "#EAEEF2"
    readonly property color codeButtonHover: isDark ? "#2A425E" : "#D8DEE4"
    readonly property color codeDivider:     isDark ? "#22344D" : "#E3E9EF"

    // Código en línea y selección de texto
    readonly property color inlineCodeBackground: isDark ? "#24344D" : "#EFF1F3"
    readonly property color inlineCodeBorder:     isDark ? "#3D4F6A" : "#D0D7DE"
    readonly property color inlineCodeText:       isDark ? "#FF8A80" : "#C62828"
    readonly property color selectionBackground:  isDark ? "#2F5D8A" : "#B6D4FE"
    readonly property color selectionText:        isDark ? "#FFFFFF" : "#1E1E1E"

    // Inputs y controles
    readonly property color inputBackground: isDark ? "#0F3460" : "#FAFAFA"
    readonly property color hoverOverlay:    isDark ? "#4A5A6A" : "#E0E0E0"

    // Status indicator helper
    function statusColor(health) {
        if (health === "available") return accentLocal
        if (health === "starting") return accentWarning
        return accentError
    }
}
