import SwiftUI

struct MaterialTheme: AppTheme {
    let id = "material"
    let name = "Material"
    let description = "Material Design principles with elevation, color system, and accessible components."

    let colors = ThemeColors(
        background: Color(.sRGB, red: 0.949, green: 0.949, blue: 0.949, opacity: 1),
        surface: Color.white,
        elevated: Color.white,
        primary: Color(.sRGB, red: 0.384, green: 0.0, blue: 0.933, opacity: 1),
        secondary: Color(.sRGB, red: 0.012, green: 0.663, blue: 0.957, opacity: 1),
        accent: Color(.sRGB, red: 0.012, green: 0.663, blue: 0.957, opacity: 1),
        textPrimary: Color(.sRGB, red: 0.0, green: 0.0, blue: 0.0, opacity: 0.87),
        textSecondary: Color(.sRGB, red: 0.0, green: 0.0, blue: 0.0, opacity: 0.6),
        textMuted: Color(.sRGB, red: 0.0, green: 0.0, blue: 0.0, opacity: 0.38),
        border: Color(.sRGB, red: 0.0, green: 0.0, blue: 0.0, opacity: 0.12),
        success: Color(.sRGB, red: 0.18, green: 0.49, blue: 0.20, opacity: 1),
        warning: Color(.sRGB, red: 1.0, green: 0.60, blue: 0.0, opacity: 1),
        error: Color(.sRGB, red: 0.69, green: 0.0, blue: 0.13, opacity: 1)
    )

    var darkColors: ThemeColors? {
        ThemeColors(
            background: Color(.sRGB, red: 0.071, green: 0.071, blue: 0.071, opacity: 1),
            surface: Color(.sRGB, red: 0.118, green: 0.118, blue: 0.118, opacity: 1),
            elevated: Color(.sRGB, red: 0.157, green: 0.157, blue: 0.157, opacity: 1),
            primary: Color(.sRGB, red: 0.694, green: 0.573, blue: 1.0, opacity: 1),
            secondary: Color(.sRGB, red: 0.384, green: 0.804, blue: 1.0, opacity: 1),
            accent: Color(.sRGB, red: 0.384, green: 0.804, blue: 1.0, opacity: 1),
            textPrimary: Color(.sRGB, red: 1.0, green: 1.0, blue: 1.0, opacity: 0.87),
            textSecondary: Color(.sRGB, red: 1.0, green: 1.0, blue: 1.0, opacity: 0.6),
            textMuted: Color(.sRGB, red: 1.0, green: 1.0, blue: 1.0, opacity: 0.38),
            border: Color(.sRGB, red: 1.0, green: 1.0, blue: 1.0, opacity: 0.12),
            success: Color(.sRGB, red: 0.49, green: 0.87, blue: 0.45, opacity: 1),
            warning: Color(.sRGB, red: 1.0, green: 0.70, blue: 0.2, opacity: 1),
            error: Color(.sRGB, red: 0.94, green: 0.47, blue: 0.53, opacity: 1)
        )
    }

    let typography = ThemeTypography(
        titleFont: .system(size: 28, weight: .bold, design: .default),
        headlineFont: .system(size: 20, weight: .medium, design: .default),
        bodyFont: .system(size: 16, weight: .regular, design: .default),
        captionFont: .system(size: 12, weight: .regular, design: .default),
        labelFont: .system(size: 14, weight: .medium, design: .default),
        monoFont: .system(size: 14, weight: .regular, design: .monospaced)
    )

    let layout = ThemeLayout(
        spacingXS: 4, spacingSM: 8, spacingMD: 16, spacingLG: 24, spacingXL: 32,
        cornerRadiusSM: 4, cornerRadiusMD: 8, cornerRadiusLG: 16,
        strokeWidth: 1, shadowRadius: 8, shadowOpacity: 0.15
    )

    let components = ThemeComponents(
        buttonStyle: ButtonStyleConfig(horizontalPadding: 24, verticalPadding: 14, cornerRadius: 4, borderWidth: 0, font: .system(size: 14, weight: .medium)),
        cardStyle: CardStyleConfig(padding: 16, cornerRadius: 8, shadowRadius: 8, borderWidth: 0),
        textFieldStyle: TextFieldStyleConfig(cornerRadius: 4, borderWidth: 1, padding: 16),
        listRowStyle: ListRowStyleConfig(verticalPadding: 14, horizontalPadding: 16, separatorInset: 16)
    )

    let supportsColorScheme = true
}
