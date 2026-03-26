import SwiftUI

struct NeumorphismTheme: AppTheme {
    let id = "neumorphism"
    let name = "Neumorphism"
    let description = "Soft, tactile surfaces with subtle inset and outset shadow effects."

    let colors = ThemeColors(
        background: Color(.sRGB, red: 0.906, green: 0.914, blue: 0.933, opacity: 1),
        surface: Color(.sRGB, red: 0.906, green: 0.914, blue: 0.933, opacity: 1),
        elevated: Color(.sRGB, red: 0.937, green: 0.945, blue: 0.961, opacity: 1),
        primary: Color(.sRGB, red: 0.388, green: 0.498, blue: 0.980, opacity: 1),
        secondary: Color(.sRGB, red: 0.584, green: 0.631, blue: 0.725, opacity: 1),
        accent: Color(.sRGB, red: 0.388, green: 0.498, blue: 0.980, opacity: 1),
        textPrimary: Color(.sRGB, red: 0.22, green: 0.25, blue: 0.32, opacity: 1),
        textSecondary: Color(.sRGB, red: 0.45, green: 0.50, blue: 0.60, opacity: 1),
        textMuted: Color(.sRGB, red: 0.65, green: 0.70, blue: 0.78, opacity: 1),
        border: Color(.sRGB, red: 0.75, green: 0.78, blue: 0.85, opacity: 0.5),
        success: Color(.sRGB, red: 0.204, green: 0.780, blue: 0.349, opacity: 1),
        warning: Color(.sRGB, red: 1.0, green: 0.584, blue: 0.0, opacity: 1),
        error: Color(.sRGB, red: 1.0, green: 0.231, blue: 0.188, opacity: 1)
    )

    var darkColors: ThemeColors? {
        ThemeColors(
            background: Color(.sRGB, red: 0.18, green: 0.19, blue: 0.22, opacity: 1),
            surface: Color(.sRGB, red: 0.18, green: 0.19, blue: 0.22, opacity: 1),
            elevated: Color(.sRGB, red: 0.21, green: 0.22, blue: 0.26, opacity: 1),
            primary: Color(.sRGB, red: 0.45, green: 0.56, blue: 1.0, opacity: 1),
            secondary: Color(.sRGB, red: 0.5, green: 0.56, blue: 0.65, opacity: 1),
            accent: Color(.sRGB, red: 0.45, green: 0.56, blue: 1.0, opacity: 1),
            textPrimary: Color(.sRGB, red: 0.87, green: 0.89, blue: 0.94, opacity: 1),
            textSecondary: Color(.sRGB, red: 0.60, green: 0.63, blue: 0.70, opacity: 1),
            textMuted: Color(.sRGB, red: 0.40, green: 0.43, blue: 0.50, opacity: 1),
            border: Color(.sRGB, red: 0.30, green: 0.32, blue: 0.38, opacity: 0.5),
            success: Color(.sRGB, red: 0.204, green: 0.780, blue: 0.349, opacity: 1),
            warning: Color(.sRGB, red: 1.0, green: 0.584, blue: 0.0, opacity: 1),
            error: Color(.sRGB, red: 1.0, green: 0.231, blue: 0.188, opacity: 1)
        )
    }

    let typography = ThemeTypography(
        titleFont: .system(size: 28, weight: .semibold, design: .rounded),
        headlineFont: .system(size: 20, weight: .medium, design: .rounded),
        bodyFont: .system(size: 16, weight: .regular, design: .rounded),
        captionFont: .system(size: 12, weight: .regular, design: .rounded),
        labelFont: .system(size: 14, weight: .medium, design: .rounded),
        monoFont: .system(size: 14, weight: .regular, design: .monospaced)
    )

    let layout = ThemeLayout(
        spacingXS: 4, spacingSM: 8, spacingMD: 16, spacingLG: 24, spacingXL: 32,
        cornerRadiusSM: 12, cornerRadiusMD: 20, cornerRadiusLG: 28,
        strokeWidth: 0, shadowRadius: 10, shadowOpacity: 0.15
    )

    let components = ThemeComponents(
        buttonStyle: ButtonStyleConfig(horizontalPadding: 20, verticalPadding: 14, cornerRadius: 20, borderWidth: 0, font: .system(size: 16, weight: .semibold, design: .rounded)),
        cardStyle: CardStyleConfig(padding: 20, cornerRadius: 24, shadowRadius: 10, borderWidth: 0),
        textFieldStyle: TextFieldStyleConfig(cornerRadius: 16, borderWidth: 0, padding: 14),
        listRowStyle: ListRowStyleConfig(verticalPadding: 14, horizontalPadding: 16, separatorInset: 16)
    )

    let supportsColorScheme = true
}
