import SwiftUI

// MARK: - Color Tokens
struct ThemeColors {
    let background: Color
    let surface: Color
    let elevated: Color
    let primary: Color
    let secondary: Color
    let accent: Color
    let textPrimary: Color
    let textSecondary: Color
    let textMuted: Color
    let border: Color
    let success: Color
    let warning: Color
    let error: Color
}

// MARK: - Typography Tokens
struct ThemeTypography {
    let titleFont: Font
    let headlineFont: Font
    let bodyFont: Font
    let captionFont: Font
    let labelFont: Font
    let monoFont: Font
}

// MARK: - Layout Tokens
struct ThemeLayout {
    let spacingXS: CGFloat
    let spacingSM: CGFloat
    let spacingMD: CGFloat
    let spacingLG: CGFloat
    let spacingXL: CGFloat
    let cornerRadiusSM: CGFloat
    let cornerRadiusMD: CGFloat
    let cornerRadiusLG: CGFloat
    let strokeWidth: CGFloat
    let shadowRadius: CGFloat
    let shadowOpacity: Double
}

// MARK: - Component Styling
struct ThemeComponents {
    let buttonStyle: ButtonStyleConfig
    let cardStyle: CardStyleConfig
    let textFieldStyle: TextFieldStyleConfig
    let listRowStyle: ListRowStyleConfig
}

struct ButtonStyleConfig {
    let horizontalPadding: CGFloat
    let verticalPadding: CGFloat
    let cornerRadius: CGFloat
    let borderWidth: CGFloat
    let font: Font
}

struct CardStyleConfig {
    let padding: CGFloat
    let cornerRadius: CGFloat
    let shadowRadius: CGFloat
    let borderWidth: CGFloat
}

struct TextFieldStyleConfig {
    let cornerRadius: CGFloat
    let borderWidth: CGFloat
    let padding: CGFloat
}

struct ListRowStyleConfig {
    let verticalPadding: CGFloat
    let horizontalPadding: CGFloat
    let separatorInset: CGFloat
}

// MARK: - Theme Protocol
protocol AppTheme {
    var id: String { get }
    var name: String { get }
    var description: String { get }
    var colors: ThemeColors { get }
    var typography: ThemeTypography { get }
    var layout: ThemeLayout { get }
    var components: ThemeComponents { get }
    var supportsColorScheme: Bool { get }
    var darkColors: ThemeColors? { get }
}

extension AppTheme {
    var supportsColorScheme: Bool { true }
    var darkColors: ThemeColors? { nil }

    func effectiveColors(for colorScheme: ColorScheme) -> ThemeColors {
        if colorScheme == .dark, let dark = darkColors {
            return dark
        }
        return colors
    }
}

// MARK: - Environment Key
struct ThemeKey: EnvironmentKey {
    static let defaultValue: any AppTheme = MinimalTheme()
}

struct ColorSchemeOverrideKey: EnvironmentKey {
    static let defaultValue: ColorScheme? = nil
}

extension EnvironmentValues {
    var appTheme: any AppTheme {
        get { self[ThemeKey.self] }
        set { self[ThemeKey.self] = newValue }
    }
    var colorSchemeOverride: ColorScheme? {
        get { self[ColorSchemeOverrideKey.self] }
        set { self[ColorSchemeOverrideKey.self] = newValue }
    }
}
