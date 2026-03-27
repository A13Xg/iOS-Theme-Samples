import SwiftUI

// MARK: - Typography Helpers
extension Font {
    static func themedTitle(weight: Font.Weight = .bold) -> Font {
        .system(size: 28, weight: weight, design: .default)
    }
    static func themedHeadline(weight: Font.Weight = .semibold) -> Font {
        .system(size: 20, weight: weight, design: .default)
    }
    static func themedBody(weight: Font.Weight = .regular) -> Font {
        .system(size: 16, weight: weight, design: .default)
    }
    static func themedCaption(weight: Font.Weight = .regular) -> Font {
        .system(size: 12, weight: weight, design: .default)
    }
    static func themedLabel(weight: Font.Weight = .medium) -> Font {
        .system(size: 14, weight: weight, design: .default)
    }
    static func themedMono(size: CGFloat = 14) -> Font {
        .system(size: size, weight: .regular, design: .monospaced)
    }
}

// MARK: - Typography Scale
struct TypographyScale {
    static let xs: CGFloat   = 10
    static let sm: CGFloat   = 12
    static let base: CGFloat = 14
    static let md: CGFloat   = 16
    static let lg: CGFloat   = 20
    static let xl: CGFloat   = 24
    static let xxl: CGFloat  = 28
    static let xxxl: CGFloat = 34
}
