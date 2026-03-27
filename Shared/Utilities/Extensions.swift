import SwiftUI

// MARK: - View Extensions
extension View {
    /// Apply the app theme background color
    func themedBackground(_ color: Color) -> some View {
        self.background(color.ignoresSafeArea())
    }

    /// Apply a conditional modifier
    @ViewBuilder
    func `if`<Transform: View>(_ condition: Bool, transform: (Self) -> Transform) -> some View {
        if condition {
            transform(self)
        } else {
            self
        }
    }

    /// Apply redacted shimmer for skeleton loading
    func shimmer(isLoading: Bool) -> some View {
        self.redacted(reason: isLoading ? .placeholder : [])
    }
}

// MARK: - String Extensions
extension String {
    var isValidEmail: Bool {
        let pattern = #"^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$"#
        return self.range(of: pattern, options: .regularExpression) != nil
    }

    var isValidPassword: Bool {
        self.count >= 8
    }

    func truncated(to length: Int, trailing: String = "…") -> String {
        guard self.count > length else { return self }
        return String(self.prefix(length)) + trailing
    }
}

// MARK: - Date Extensions
extension Date {
    var relativeString: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .full
        return formatter.localizedString(for: self, relativeTo: Date())
    }

    var shortTimeString: String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: self)
    }
}

// MARK: - Array Extensions
extension Array {
    subscript(safe index: Int) -> Element? {
        guard index >= 0, index < count else { return nil }
        return self[index]
    }
}
