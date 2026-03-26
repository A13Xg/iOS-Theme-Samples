import SwiftUI

struct GlassmorphismTheme: AppTheme {
    let id = "glassmorphism"
    let name = "Glassmorphism"
    let description = "Frosted glass surfaces with translucency, vivid accents, and light blur effects."

    let colors = ThemeColors(
        background: Color(.sRGB, red: 0.53, green: 0.45, blue: 0.90, opacity: 1),
        surface: Color(.sRGB, red: 1.0, green: 1.0, blue: 1.0, opacity: 0.15),
        elevated: Color(.sRGB, red: 1.0, green: 1.0, blue: 1.0, opacity: 0.25),
        primary: Color(.sRGB, red: 0.38, green: 0.20, blue: 1.0, opacity: 1),
        secondary: Color(.sRGB, red: 0.96, green: 0.36, blue: 0.73, opacity: 1),
        accent: Color(.sRGB, red: 0.38, green: 0.85, blue: 1.0, opacity: 1),
        textPrimary: Color.white,
        textSecondary: Color(.sRGB, red: 1.0, green: 1.0, blue: 1.0, opacity: 0.7),
        textMuted: Color(.sRGB, red: 1.0, green: 1.0, blue: 1.0, opacity: 0.45),
        border: Color(.sRGB, red: 1.0, green: 1.0, blue: 1.0, opacity: 0.25),
        success: Color(.sRGB, red: 0.31, green: 0.98, blue: 0.60, opacity: 1),
        warning: Color(.sRGB, red: 1.0, green: 0.83, blue: 0.28, opacity: 1),
        error: Color(.sRGB, red: 1.0, green: 0.40, blue: 0.55, opacity: 1)
    )

    var darkColors: ThemeColors? {
        ThemeColors(
            background: Color(.sRGB, red: 0.08, green: 0.06, blue: 0.20, opacity: 1),
            surface: Color(.sRGB, red: 1.0, green: 1.0, blue: 1.0, opacity: 0.08),
            elevated: Color(.sRGB, red: 1.0, green: 1.0, blue: 1.0, opacity: 0.14),
            primary: Color(.sRGB, red: 0.55, green: 0.40, blue: 1.0, opacity: 1),
            secondary: Color(.sRGB, red: 1.0, green: 0.45, blue: 0.78, opacity: 1),
            accent: Color(.sRGB, red: 0.38, green: 0.85, blue: 1.0, opacity: 1),
            textPrimary: Color.white,
            textSecondary: Color(.sRGB, red: 1.0, green: 1.0, blue: 1.0, opacity: 0.65),
            textMuted: Color(.sRGB, red: 1.0, green: 1.0, blue: 1.0, opacity: 0.40),
            border: Color(.sRGB, red: 1.0, green: 1.0, blue: 1.0, opacity: 0.15),
            success: Color(.sRGB, red: 0.31, green: 0.98, blue: 0.60, opacity: 1),
            warning: Color(.sRGB, red: 1.0, green: 0.83, blue: 0.28, opacity: 1),
            error: Color(.sRGB, red: 1.0, green: 0.45, blue: 0.58, opacity: 1)
        )
    }

    let typography = ThemeTypography(
        titleFont: .system(size: 28, weight: .bold, design: .rounded),
        headlineFont: .system(size: 20, weight: .semibold, design: .rounded),
        bodyFont: .system(size: 16, weight: .regular, design: .rounded),
        captionFont: .system(size: 12, weight: .regular, design: .rounded),
        labelFont: .system(size: 14, weight: .medium, design: .rounded),
        monoFont: .system(size: 14, weight: .regular, design: .monospaced)
    )

    let layout = ThemeLayout(
        spacingXS: 4, spacingSM: 8, spacingMD: 16, spacingLG: 24, spacingXL: 32,
        cornerRadiusSM: 12, cornerRadiusMD: 20, cornerRadiusLG: 28,
        strokeWidth: 1, shadowRadius: 20, shadowOpacity: 0.25
    )

    let components = ThemeComponents(
        buttonStyle: ButtonStyleConfig(horizontalPadding: 20, verticalPadding: 13, cornerRadius: 20, borderWidth: 1, font: .system(size: 16, weight: .semibold, design: .rounded)),
        cardStyle: CardStyleConfig(padding: 20, cornerRadius: 24, shadowRadius: 20, borderWidth: 1),
        textFieldStyle: TextFieldStyleConfig(cornerRadius: 16, borderWidth: 1, padding: 14),
        listRowStyle: ListRowStyleConfig(verticalPadding: 13, horizontalPadding: 16, separatorInset: 16)
    )

    let supportsColorScheme = true
}
