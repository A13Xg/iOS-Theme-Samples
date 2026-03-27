import SwiftUI

// MARK: - Spacing Scale
enum Spacing {
    static let xs: CGFloat  = 4
    static let sm: CGFloat  = 8
    static let md: CGFloat  = 16
    static let lg: CGFloat  = 24
    static let xl: CGFloat  = 32
    static let xxl: CGFloat = 48
    static let xxxl: CGFloat = 64
}

// MARK: - Corner Radius Scale
enum CornerRadius {
    static let none: CGFloat = 0
    static let sm: CGFloat   = 4
    static let md: CGFloat   = 8
    static let lg: CGFloat   = 16
    static let xl: CGFloat   = 24
    static let full: CGFloat = 9999
}

// MARK: - Shadow Tokens
struct ShadowToken {
    let color: Color
    let radius: CGFloat
    let x: CGFloat
    let y: CGFloat
    let opacity: Double

    static let none   = ShadowToken(color: .black, radius: 0,  x: 0, y: 0, opacity: 0)
    static let soft   = ShadowToken(color: .black, radius: 4,  x: 0, y: 2, opacity: 0.08)
    static let medium = ShadowToken(color: .black, radius: 8,  x: 0, y: 4, opacity: 0.12)
    static let strong = ShadowToken(color: .black, radius: 16, x: 0, y: 8, opacity: 0.18)
}
