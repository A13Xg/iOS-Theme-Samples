import SwiftUI

struct ThemedCard<Content: View>: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme

    let content: () -> Content

    init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content
    }

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var config: CardStyleConfig { theme.components.cardStyle }
    private var layout: ThemeLayout { theme.layout }

    var body: some View {
        content()
            .padding(config.padding)
            .background(colors.surface)
            .cornerRadius(config.cornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: config.cornerRadius)
                    .stroke(colors.border, lineWidth: config.borderWidth)
            )
            .shadow(
                color: Color.black.opacity(layout.shadowOpacity),
                radius: config.shadowRadius,
                x: 0,
                y: config.shadowRadius / 2
            )
    }
}
