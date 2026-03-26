import SwiftUI

struct NatureOrganicTheme: AppTheme {
    let id = "nature-organic"
    let name = "Nature & Organic"
    let description = "Earth-toned palette inspired by nature with organic forms and warm, inviting typography."

    let colors = ThemeColors(
        background: Color(.sRGB, red: 0.965, green: 0.953, blue: 0.925, opacity: 1),
        surface: Color(.sRGB, red: 0.984, green: 0.976, blue: 0.953, opacity: 1),
        elevated: Color(.sRGB, red: 1.0, green: 0.992, blue: 0.969, opacity: 1),
        primary: Color(.sRGB, red: 0.231, green: 0.451, blue: 0.239, opacity: 1),
        secondary: Color(.sRGB, red: 0.529, green: 0.349, blue: 0.196, opacity: 1),
        accent: Color(.sRGB, red: 0.737, green: 0.549, blue: 0.275, opacity: 1),
        textPrimary: Color(.sRGB, red: 0.173, green: 0.149, blue: 0.118, opacity: 1),
        textSecondary: Color(.sRGB, red: 0.392, green: 0.349, blue: 0.294, opacity: 1),
        textMuted: Color(.sRGB, red: 0.596, green: 0.553, blue: 0.490, opacity: 1),
        border: Color(.sRGB, red: 0.737, green: 0.690, blue: 0.608, opacity: 0.6),
        success: Color(.sRGB, red: 0.231, green: 0.580, blue: 0.239, opacity: 1),
        warning: Color(.sRGB, red: 0.827, green: 0.576, blue: 0.055, opacity: 1),
        error: Color(.sRGB, red: 0.729, green: 0.216, blue: 0.161, opacity: 1)
    )

    var darkColors: ThemeColors? {
        ThemeColors(
            background: Color(.sRGB, red: 0.110, green: 0.102, blue: 0.082, opacity: 1),
            surface: Color(.sRGB, red: 0.149, green: 0.137, blue: 0.110, opacity: 1),
            elevated: Color(.sRGB, red: 0.188, green: 0.173, blue: 0.141, opacity: 1),
            primary: Color(.sRGB, red: 0.443, green: 0.718, blue: 0.451, opacity: 1),
            secondary: Color(.sRGB, red: 0.737, green: 0.549, blue: 0.353, opacity: 1),
            accent: Color(.sRGB, red: 0.882, green: 0.706, blue: 0.408, opacity: 1),
            textPrimary: Color(.sRGB, red: 0.933, green: 0.914, blue: 0.875, opacity: 1),
            textSecondary: Color(.sRGB, red: 0.706, green: 0.671, blue: 0.604, opacity: 1),
            textMuted: Color(.sRGB, red: 0.510, green: 0.482, blue: 0.427, opacity: 1),
            border: Color(.sRGB, red: 0.353, green: 0.318, blue: 0.259, opacity: 0.6),
            success: Color(.sRGB, red: 0.443, green: 0.776, blue: 0.451, opacity: 1),
            warning: Color(.sRGB, red: 0.929, green: 0.706, blue: 0.216, opacity: 1),
            error: Color(.sRGB, red: 0.906, green: 0.400, blue: 0.345, opacity: 1)
        )
    }

    let typography = ThemeTypography(
        titleFont: .system(size: 28, weight: .bold, design: .serif),
        headlineFont: .system(size: 20, weight: .semibold, design: .serif),
        bodyFont: .system(size: 16, weight: .regular, design: .serif),
        captionFont: .system(size: 12, weight: .regular, design: .default),
        labelFont: .system(size: 14, weight: .medium, design: .default),
        monoFont: .system(size: 14, weight: .regular, design: .monospaced)
    )

    let layout = ThemeLayout(
        spacingXS: 4, spacingSM: 8, spacingMD: 16, spacingLG: 24, spacingXL: 32,
        cornerRadiusSM: 8, cornerRadiusMD: 16, cornerRadiusLG: 24,
        strokeWidth: 1, shadowRadius: 6, shadowOpacity: 0.08
    )

    let components = ThemeComponents(
        buttonStyle: ButtonStyleConfig(horizontalPadding: 20, verticalPadding: 13, cornerRadius: 16, borderWidth: 1, font: .system(size: 16, weight: .medium, design: .serif)),
        cardStyle: CardStyleConfig(padding: 18, cornerRadius: 20, shadowRadius: 6, borderWidth: 1),
        textFieldStyle: TextFieldStyleConfig(cornerRadius: 12, borderWidth: 1, padding: 13),
        listRowStyle: ListRowStyleConfig(verticalPadding: 13, horizontalPadding: 16, separatorInset: 16)
    )

    let supportsColorScheme = true
}
