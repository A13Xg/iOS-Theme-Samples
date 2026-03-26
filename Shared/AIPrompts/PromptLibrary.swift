import Foundation

// MARK: - Prompt Library
/// Central catalog of all AI prompts. Prompts are contextualized to a specific
/// template ID and/or theme, so they can be filtered and presented in-app based
/// on what the user is currently viewing.
final class PromptLibrary {

    static let shared = PromptLibrary()
    private init() {}

    // MARK: - Full Catalog
    lazy var allPrompts: [AIPrompt] = {
        onboardingPrompts + authPrompts + shoppingPrompts +
        settingsPrompts + messagingPrompts + dashboardPrompts +
        themeSpecificPrompts + crossCuttingPrompts
    }()

    // MARK: - Filtering
    func prompts(for filter: PromptFilter) -> [AIPrompt] {
        allPrompts.filter { prompt in
            if let tid = filter.templateID, prompt.templateID != nil, prompt.templateID != tid { return false }
            if let cat = filter.category, prompt.category != cat { return false }
            if !filter.searchText.isEmpty {
                let q = filter.searchText.lowercased()
                return prompt.title.lowercased().contains(q)
                    || prompt.summary.lowercased().contains(q)
                    || prompt.tags.contains { $0.lowercased().contains(q) }
            }
            return true
        }
    }

    /// Returns prompts best suited to the given template + active theme combination
    func prompts(templateID: String, themeID: String) -> [AIPrompt] {
        allPrompts.filter { prompt in
            guard prompt.templateID == templateID || prompt.templateID == nil else { return false }
            if prompt.themeIDs.isEmpty { return true }
            return prompt.themeIDs.contains(themeID)
        }
    }

    func prompt(id: String) -> AIPrompt? {
        allPrompts.first { $0.id == id }
    }

    // MARK: - Onboarding Prompts
    private var onboardingPrompts: [AIPrompt] {[
        AIPrompt(
            id: "onboarding-paging-minimal",
            title: "Paging Onboarding Flow",
            summary: "Multi-step TabView pager with progress dots and animated page transitions.",
            promptText: """
            Build a SwiftUI onboarding flow using `TabView` with `.tabViewStyle(.page)`.
            Visual requirements (Minimal theme): white/light-grey background, system blue \
            primary color, SF Pro typography, 8 pt corner radii, 1 pt borders, subtle \
            drop-shadow on cards.

            Implement:
            - 4 pages, each with a large SF Symbol icon (size 80), bold title, body text, \
              and an optional illustration placeholder (`RoundedRectangle` tinted with \
              `primary.opacity(0.15)`).
            - Custom `PageDotsView` using `HStack` of `Circle` shapes (active = primary color, \
              inactive = border color) animated with `.animation(.spring())`.
            - A "Get Started" `ThemedButton` on the last page that calls `onComplete()`.
            - A "Skip" ghost button (top-trailing) on all pages except the last.
            - Use `@State var currentPage: Int` and `withAnimation` for transitions.

            Accessibility: add `.accessibilityLabel` to each page icon; expose the current \
            page as `accessibilityValue`.
            """,
            templateID: "onboarding",
            themeIDs: ["minimal"],
            category: .animation,
            tags: ["TabView", "paging", "progress", "animation", "onboarding"],
            relatedPromptIDs: ["onboarding-animation-spring", "nav-deep-link"]
        ),
        AIPrompt(
            id: "onboarding-paging-brutalism",
            title: "Brutalist Paging Onboarding",
            summary: "Hard-edged, high-contrast pager with thick borders and heavy type.",
            promptText: """
            Build a SwiftUI onboarding pager for the Brutalism theme.
            Visual requirements: pure white background, black borders at 3 pt strokeWidth, \
            zero corner radius everywhere, `.system(size: 32, weight: .black)` titles, \
            red accent (`#FF3300`) for the CTA button only.

            Implement:
            - Each page uses a full-bleed colored rectangle (alternating black/white) as \
              the header area, with the icon cut out via `.blendMode(.destinationOut)`.
            - Navigation dots replaced by a bold fraction label: "01 / 04".
            - The "NEXT →" button is a full-width black rectangle with white `.black`-weight \
              text and a 3 pt black border offset by 4 pt (brutalist shadow: \
              `.offset(x: 4, y: 4)` of a black rectangle behind).
            - Swipe gesture using `DragGesture` to advance pages (no TabView paging style).

            Accessibility: respect `reduceMotion`; skip the offset shadow animation when enabled.
            """,
            templateID: "onboarding",
            themeIDs: ["brutalism"],
            category: .animation,
            tags: ["paging", "brutalism", "gesture", "high-contrast"],
            relatedPromptIDs: ["onboarding-paging-minimal", "interaction-drag"]
        ),
        AIPrompt(
            id: "onboarding-paging-futuristic",
            title: "Neon Onboarding Screens",
            summary: "Dark-base pager with neon glow accents and glassy cards.",
            promptText: """
            Build a SwiftUI onboarding pager for the Futuristic / Neon theme.
            Visual requirements: deep navy background (#0D0D1A), neon cyan accent \
            (#00FFD1), thin 1 pt cyan borders, large corner radii (24 pt), prominent \
            glow via `.shadow(color: cyan.opacity(0.6), radius: 20)`.

            Implement:
            - Each page card uses `.ultraThinMaterial` background with a neon-colored \
              gradient border (via `AngularGradient`).
            - SF Symbols icons rendered in neon cyan with a layered `.shadow` for glow.
            - Animated background: a slow `RotationEffect` on an off-screen `RadialGradient` \
              ellipse at 0.4 opacity using `withAnimation(.linear(duration: 20).repeatForever(autoreverses: false))`.
            - A pulsing "Continue" button that scales from 1.0 → 1.04 on a repeating spring.
            - Skip link in muted cyan text, no border.

            Accessibility: provide `.accessibilityIgnoresInvertColors(true)` on gradient decorations.
            """,
            templateID: "onboarding",
            themeIDs: ["futuristic"],
            category: .animation,
            tags: ["neon", "glow", "dark", "animation", "glassmorphism"],
            relatedPromptIDs: ["onboarding-paging-minimal", "theme-glassmorphism-surface"]
        ),
        AIPrompt(
            id: "onboarding-animation-spring",
            title: "Spring Transition Between Pages",
            summary: "Offset-based spring animation to slide onboarding pages in/out.",
            promptText: """
            Add a custom spring transition between onboarding pages using offset animation \
            instead of `TabView` paging, giving full control over easing.

            Implementation:
            ```swift
            @State private var page = 0
            @State private var dragOffset: CGFloat = 0

            // In the view:
            ZStack {
                ForEach(0..<pages.count, id: \\.self) { idx in
                    PageView(page: pages[idx])
                        .offset(x: CGFloat(idx - page) * UIScreen.main.bounds.width + dragOffset)
                        .animation(.interpolatingSpring(stiffness: 300, damping: 30), value: page)
                }
            }
            .gesture(
                DragGesture()
                    .onChanged { dragOffset = $0.translation.width }
                    .onEnded { v in
                        withAnimation(.interpolatingSpring(stiffness: 300, damping: 30)) {
                            if v.translation.width < -50 { page = min(page + 1, pages.count - 1) }
                            if v.translation.width > 50  { page = max(page - 1, 0) }
                            dragOffset = 0
                        }
                    }
            )
            ```
            Apply this pattern to any template. The stiffness/damping values tune the feel: \
            higher stiffness = snappier, lower damping = more bounce.
            """,
            templateID: "onboarding",
            themeIDs: [],
            category: .animation,
            tags: ["spring", "animation", "gesture", "offset"],
            relatedPromptIDs: ["onboarding-paging-minimal", "onboarding-paging-brutalism"]
        ),
    ]}

    // MARK: - Authentication Prompts
    private var authPrompts: [AIPrompt] {[
        AIPrompt(
            id: "auth-form-validation",
            title: "Inline Form Validation",
            summary: "Real-time email/password validation with per-field error messages.",
            promptText: """
            Add real-time inline validation to the Authentication form using the \
            active theme's `error` color and `captionFont`.

            Requirements:
            - Email: validate on `.onChange` after the user has blurred the field \
              (track focus with `@FocusState`). Show "Enter a valid email address" if \
              the regex `[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}` doesn't match.
            - Password: minimum 8 characters; show a strength bar (3 segments: weak/fair/strong) \
              colored with theme `error`/`warning`/`success`.
            - Confirm password: show "Passwords do not match" immediately when `confirmPassword` \
              diverges from `password`.
            - Disable the submit button (`ThemedButton`) until all validations pass; \
              lower its opacity to 0.5 when disabled.
            - Each error label appears with `.transition(.opacity.combined(with: .move(edge: .top)))`.

            Style each error using the active theme's error color:
            ```swift
            Text(errorMessage)
                .font(theme.typography.captionFont)
                .foregroundColor(theme.effectiveColors(for: colorScheme).error)
                .transition(.opacity.combined(with: .move(edge: .top)))
            ```
            """,
            templateID: "auth",
            themeIDs: [],
            category: .forms,
            tags: ["validation", "form", "FocusState", "error", "regex"],
            relatedPromptIDs: ["auth-async-login", "auth-error-state"]
        ),
        AIPrompt(
            id: "auth-async-login",
            title: "Async Login with Loading State",
            summary: "Simulate async authentication with progress indicator and error handling.",
            promptText: """
            Implement async login in `AuthViewModel` with a realistic loading + error flow.

            ```swift
            @MainActor
            func login() async {
                isLoading = true
                error = nil
                do {
                    try await Task.sleep(for: .seconds(1.5))  // simulated network latency
                    guard credentials.email.contains("@") else {
                        throw AuthError.invalidCredentials
                    }
                    isAuthenticated = true
                } catch {
                    self.error = error as? AuthError ?? .unknown
                }
                isLoading = false
            }
            ```

            In the view, replace the submit button with a themed `ProgressView` while \
            `isLoading == true`. Show the error banner (themed card with `error` background \
            at 10% opacity) with a dismiss ("×") button. Support retry without resetting \
            the form fields.

            Accessibility: announce errors with `.accessibilityAnnouncement` on appearance.
            """,
            templateID: "auth",
            themeIDs: [],
            category: .dataLoading,
            tags: ["async", "await", "loading", "error-handling", "Task"],
            relatedPromptIDs: ["auth-form-validation", "auth-error-state"]
        ),
        AIPrompt(
            id: "auth-error-state",
            title: "Themed Error Banner",
            summary: "Display authentication errors in a styled banner that respects the active theme.",
            promptText: """
            Create a reusable `ErrorBannerView` that styles itself from the active theme:

            ```swift
            struct ErrorBannerView: View {
                @Environment(\\.appTheme) private var theme
                @Environment(\\.colorScheme) private var colorScheme
                let message: String
                let onDismiss: () -> Void

                var body: some View {
                    let c = theme.effectiveColors(for: colorScheme)
                    HStack(spacing: theme.layout.spacingSM) {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundColor(c.error)
                        Text(message)
                            .font(theme.typography.captionFont)
                            .foregroundColor(c.error)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        Button(action: onDismiss) {
                            Image(systemName: "xmark")
                                .foregroundColor(c.error)
                        }
                    }
                    .padding(theme.layout.spacingMD)
                    .background(c.error.opacity(0.10))
                    .cornerRadius(theme.components.cardStyle.cornerRadius)
                    .overlay(
                        RoundedRectangle(cornerRadius: theme.components.cardStyle.cornerRadius)
                            .stroke(c.error.opacity(0.3), lineWidth: theme.layout.strokeWidth)
                    )
                    .transition(.move(edge: .top).combined(with: .opacity))
                }
            }
            ```
            For Brutalism: cornerRadius is 0, border is 3 pt solid error color. \
            For Futuristic: add `.shadow(color: c.error.opacity(0.4), radius: 12)`.
            """,
            templateID: "auth",
            themeIDs: [],
            category: .forms,
            tags: ["error", "banner", "themed", "reusable"],
            relatedPromptIDs: ["auth-async-login", "auth-form-validation"]
        ),
    ]}

    // MARK: - Shopping Prompts
    private var shoppingPrompts: [AIPrompt] {[
        AIPrompt(
            id: "shopping-grid-list-toggle",
            title: "Grid / List View Toggle",
            summary: "Animated switch between grid and list product layouts.",
            promptText: """
            Add a grid/list toggle to `ShoppingView` using `LazyVGrid` / `LazyVStack` \
            with a smooth `withAnimation` transition.

            ```swift
            @State private var isGrid = true

            // Toggle button in toolbar:
            Button {
                withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) { isGrid.toggle() }
            } label: {
                Image(systemName: isGrid ? "list.bullet" : "square.grid.2x2")
                    .foregroundColor(theme.effectiveColors(for: colorScheme).primary)
            }

            // Content:
            if isGrid {
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: layout.spacingMD) {
                    ForEach(viewModel.filteredProducts) { ProductCard(product: $0) }
                }
            } else {
                LazyVStack(spacing: layout.spacingSM) {
                    ForEach(viewModel.filteredProducts) { ProductRow(product: $0) }
                }
            }
            ```

            `ProductCard` uses `ThemedCard` with a square image placeholder. \
            `ProductRow` uses `ThemedListRow` with a smaller 56×56 thumbnail. \
            Both share the same product data model.

            The transition uses `.asymmetric(insertion: .scale.combined(with: .opacity), removal: .opacity)`.
            """,
            templateID: "shopping",
            themeIDs: [],
            category: .layout,
            tags: ["grid", "list", "toggle", "LazyVGrid", "animation"],
            relatedPromptIDs: ["shopping-pull-refresh", "shopping-empty-state"]
        ),
        AIPrompt(
            id: "shopping-pull-refresh",
            title: "Pull-to-Refresh with Async Data",
            summary: "SwiftUI refreshable modifier with simulated async product reload.",
            promptText: """
            Implement pull-to-refresh on the shopping product list using the \
            `.refreshable` modifier and a `ShoppingViewModel` async reload.

            ViewModel:
            ```swift
            func refresh() async {
                await load(forceRefresh: true)
            }

            func load(forceRefresh: Bool = false) async {
                if !forceRefresh { isLoading = true }
                try? await Task.sleep(for: .seconds(1.2))
                products = Product.sampleProducts.shuffled()
                isLoading = false
            }
            ```

            View:
            ```swift
            ScrollView {
                productContent
            }
            .refreshable { await viewModel.refresh() }
            .task { await viewModel.load() }
            ```

            The system's `ProgressView` spinner will inherit the theme's `tint` \
            automatically. If you need a custom spinner, overlay a `LoadingView` \
            from `Shared/Components/LoadingView.swift` behind the list only while \
            `isLoading && products.isEmpty`.
            """,
            templateID: "shopping",
            themeIDs: [],
            category: .dataLoading,
            tags: ["refreshable", "async", "pull-to-refresh", "Task"],
            relatedPromptIDs: ["shopping-grid-list-toggle", "shopping-empty-state"]
        ),
        AIPrompt(
            id: "shopping-empty-state",
            title: "Empty & Error States",
            summary: "Show themed empty-state and error-state views when the product list is empty or fails.",
            promptText: """
            Handle empty and error product list states using `EmptyStateView` from \
            `Shared/Components/EmptyStateView.swift`.

            ```swift
            // In ShoppingView body:
            Group {
                if viewModel.isLoading {
                    LoadingView()
                } else if let error = viewModel.loadError {
                    EmptyStateView(
                        systemImage: "wifi.slash",
                        title: "Couldn't Load Products",
                        message: error.localizedDescription,
                        actionTitle: "Try Again",
                        action: { Task { await viewModel.load(forceRefresh: true) } }
                    )
                } else if viewModel.filteredProducts.isEmpty {
                    EmptyStateView(
                        systemImage: "magnifyingglass",
                        title: "No Results",
                        message: "Try a different search term or clear the filters.",
                        actionTitle: "Clear Filters",
                        action: { viewModel.clearFilters() }
                    )
                } else {
                    productContent
                }
            }
            ```

            `EmptyStateView` automatically uses the active theme's colors and typography, \
            so it looks native in Minimal, Brutalist, and Futuristic themes alike.
            """,
            templateID: "shopping",
            themeIDs: [],
            category: .dataLoading,
            tags: ["empty-state", "error", "UX", "feedback"],
            relatedPromptIDs: ["shopping-pull-refresh", "auth-error-state"]
        ),
    ]}

    // MARK: - Settings Prompts
    private var settingsPrompts: [AIPrompt] {[
        AIPrompt(
            id: "settings-theme-picker",
            title: "In-App Theme Picker",
            summary: "A settings row that opens a theme picker sheet, switching themes at runtime.",
            promptText: """
            Add a theme picker to `SettingsView` that lets users switch between all 10 \
            themes at runtime via `ThemeManager.shared`.

            ```swift
            @EnvironmentObject var themeManager: ThemeManager
            @State private var showThemePicker = false

            // In settings list:
            Section("Appearance") {
                Button {
                    showThemePicker = true
                } label: {
                    HStack {
                        Label("Theme", systemImage: "paintpalette")
                            .foregroundColor(colors.textPrimary)
                        Spacer()
                        Text(themeManager.currentTheme.name)
                            .foregroundColor(colors.textSecondary)
                        Image(systemName: "chevron.right")
                            .foregroundColor(colors.textMuted)
                    }
                }
            }
            .sheet(isPresented: $showThemePicker) {
                ThemePickerSheet()
                    .environmentObject(themeManager)
            }
            ```

            `ThemePickerSheet` shows a `List` of `themeManager.availableThemes` with \
            a checkmark on the current theme. Tapping calls `themeManager.select(theme:)` \
            and dismisses. The sheet itself is styled with the currently active theme, \
            so switching causes an instant visual update.
            """,
            templateID: "settings",
            themeIDs: [],
            category: .theming,
            tags: ["theme-picker", "runtime-switching", "sheet", "settings"],
            relatedPromptIDs: ["theme-all-preview", "settings-dark-mode-toggle"]
        ),
        AIPrompt(
            id: "settings-dark-mode-toggle",
            title: "Light / Dark Mode Override Toggle",
            summary: "Segmented control to force light, dark, or system appearance.",
            promptText: """
            Add a light/dark/system mode segmented control to `SettingsView`:

            ```swift
            @EnvironmentObject var themeManager: ThemeManager

            Picker("Appearance", selection: Binding(
                get: { themeManager.colorSchemeOverride.map { $0 == .light ? 0 : 1 } ?? 2 },
                set: { v in
                    switch v {
                    case 0: themeManager.colorSchemeOverride = .light
                    case 1: themeManager.colorSchemeOverride = .dark
                    default: themeManager.colorSchemeOverride = nil
                    }
                }
            )) {
                Text("Light").tag(0)
                Text("Dark").tag(1)
                Text("System").tag(2)
            }
            .pickerStyle(.segmented)
            ```

            The choice is persisted via `ThemeManager.saveColorScheme()` which writes to \
            `UserDefaults`. On next launch the override is restored before the first frame \
            renders, preventing a flash of wrong appearance.
            """,
            templateID: "settings",
            themeIDs: [],
            category: .theming,
            tags: ["dark-mode", "color-scheme", "segmented", "UserDefaults"],
            relatedPromptIDs: ["settings-theme-picker", "theme-all-preview"]
        ),
    ]}

    // MARK: - Messaging Prompts
    private var messagingPrompts: [AIPrompt] {[
        AIPrompt(
            id: "messaging-bubble-style",
            title: "Themed Chat Bubbles",
            summary: "Message bubbles that adopt corner radius, colors, and shadows from the active theme.",
            promptText: """
            Style the chat bubble container using the active theme's component tokens:

            ```swift
            struct BubbleView: View {
                @Environment(\\.appTheme) private var theme
                @Environment(\\.colorScheme) private var colorScheme
                let message: Message

                private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
                private var layout: ThemeLayout { theme.layout }

                var isOutgoing: Bool { message.sender == .me }

                var body: some View {
                    Text(message.text)
                        .font(theme.typography.bodyFont)
                        .foregroundColor(isOutgoing ? .white : colors.textPrimary)
                        .padding(.horizontal, layout.spacingMD)
                        .padding(.vertical, layout.spacingSM)
                        .background(isOutgoing ? colors.primary : colors.surface)
                        .cornerRadius(layout.cornerRadiusLG)
                        // Flat tail on the sender side
                        .clipShape(BubbleShape(isOutgoing: isOutgoing,
                                              radius: layout.cornerRadiusLG))
                        .shadow(color: colors.primary.opacity(layout.shadowOpacity),
                                radius: layout.shadowRadius)
                        .frame(maxWidth: UIScreen.main.bounds.width * 0.72,
                               alignment: isOutgoing ? .trailing : .leading)
                }
            }
            ```

            Brutalism override: radius = 0, incoming bubble uses a thick black border \
            instead of a shadow. Futuristic: outgoing bubble gets a neon glow shadow.
            """,
            templateID: "messaging",
            themeIDs: [],
            category: .layout,
            tags: ["chat", "bubble", "themed", "corner-radius"],
            relatedPromptIDs: ["messaging-keyboard-scroll", "messaging-typing-indicator"]
        ),
        AIPrompt(
            id: "messaging-keyboard-scroll",
            title: "Keyboard-Aware Scroll & Auto-Scroll",
            summary: "Keep the message list above the keyboard and scroll to the newest message.",
            promptText: """
            Implement keyboard avoidance and auto-scroll in `MessagingView`:

            ```swift
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: theme.layout.spacingSM) {
                        ForEach(viewModel.messages) { msg in
                            BubbleView(message: msg).id(msg.id)
                        }
                    }
                    .padding(theme.layout.spacingMD)
                }
                .scrollDismissesKeyboard(.interactively)
                .onChange(of: viewModel.messages.count) { _, _ in
                    withAnimation {
                        proxy.scrollTo(viewModel.messages.last?.id, anchor: .bottom)
                    }
                }
            }
            ```

            Apply `.safeAreaInset(edge: .bottom)` to place the input bar above the \
            keyboard without using `ignoresSafeArea`. This approach works on iOS 17+ \
            with no extra `NotificationCenter` subscribers.
            """,
            templateID: "messaging",
            themeIDs: [],
            category: .interaction,
            tags: ["keyboard", "scroll", "safeAreaInset", "ScrollViewReader"],
            relatedPromptIDs: ["messaging-bubble-style", "messaging-typing-indicator"]
        ),
        AIPrompt(
            id: "messaging-typing-indicator",
            title: "Animated Typing Indicator",
            summary: "Three bouncing dots that indicate the other party is typing.",
            promptText: """
            Build a `TypingIndicatorView` with three animated dots using staggered \
            `withAnimation` delays:

            ```swift
            struct TypingIndicatorView: View {
                @Environment(\\.appTheme) private var theme
                @Environment(\\.colorScheme) private var colorScheme
                @State private var phase = false

                private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }

                var body: some View {
                    HStack(spacing: 4) {
                        ForEach(0..<3, id: \\.self) { i in
                            Circle()
                                .fill(colors.textMuted)
                                .frame(width: 8, height: 8)
                                .offset(y: phase ? -4 : 4)
                                .animation(
                                    .easeInOut(duration: 0.45)
                                    .repeatForever(autoreverses: true)
                                    .delay(Double(i) * 0.15),
                                    value: phase
                                )
                        }
                    }
                    .padding(.horizontal, theme.layout.spacingMD)
                    .padding(.vertical, theme.layout.spacingSM)
                    .background(colors.surface)
                    .cornerRadius(theme.layout.cornerRadiusLG)
                    .onAppear { phase = true }
                }
            }
            ```

            Show/hide it with `.opacity(viewModel.isTyping ? 1 : 0)` and \
            `.animation(.easeInOut(duration: 0.2), value: viewModel.isTyping)`.
            """,
            templateID: "messaging",
            themeIDs: [],
            category: .animation,
            tags: ["typing", "dots", "animation", "chat"],
            relatedPromptIDs: ["messaging-bubble-style", "messaging-keyboard-scroll"]
        ),
    ]}

    // MARK: - Dashboard Prompts
    private var dashboardPrompts: [AIPrompt] {[
        AIPrompt(
            id: "dashboard-skeleton-loading",
            title: "Skeleton Loading Shimmer",
            summary: "Placeholder shimmer cards that animate while real data is loading.",
            promptText: """
            Use the `shimmer(isLoading:)` view modifier (defined in \
            `Shared/Utilities/Extensions.swift`) to show skeleton placeholders:

            ```swift
            // In DashboardView:
            ForEach(viewModel.isLoading ? DashboardStat.sampleStats : viewModel.stats) { stat in
                StatCard(stat: stat, isLoading: viewModel.isLoading)
                    .shimmer(isLoading: viewModel.isLoading)
            }
            ```

            The shimmer modifier overlays a moving gradient:
            ```swift
            extension View {
                func shimmer(isLoading: Bool) -> some View {
                    self.overlay(
                        isLoading
                        ? ShimmerOverlay()
                        : nil
                    )
                    .redacted(reason: isLoading ? .placeholder : [])
                }
            }

            struct ShimmerOverlay: View {
                @State private var offset: CGFloat = -1
                var body: some View {
                    LinearGradient(
                        colors: [.clear, .white.opacity(0.4), .clear],
                        startPoint: .leading, endPoint: .trailing
                    )
                    .offset(x: offset * 300)
                    .onAppear {
                        withAnimation(.linear(duration: 1.2).repeatForever(autoreverses: false)) {
                            offset = 1
                        }
                    }
                }
            }
            ```
            """,
            templateID: "dashboard",
            themeIDs: [],
            category: .dataLoading,
            tags: ["skeleton", "shimmer", "loading", "placeholder", "animation"],
            relatedPromptIDs: ["shopping-pull-refresh", "dashboard-chart-placeholder"]
        ),
        AIPrompt(
            id: "dashboard-chart-placeholder",
            title: "Bar Chart Placeholder",
            summary: "A simple SwiftUI bar chart built from theme tokens, no external dependencies.",
            promptText: """
            Build a `ThemedBarChart` in pure SwiftUI using the active theme:

            ```swift
            struct ThemedBarChart: View {
                @Environment(\\.appTheme) private var theme
                @Environment(\\.colorScheme) private var colorScheme
                let data: [(label: String, value: Double)]

                private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
                private var maxValue: Double { data.map(\\.value).max() ?? 1 }

                var body: some View {
                    HStack(alignment: .bottom, spacing: theme.layout.spacingSM) {
                        ForEach(data, id: \\.label) { point in
                            VStack(spacing: 4) {
                                Text(String(format: "%.0f", point.value))
                                    .font(theme.typography.captionFont)
                                    .foregroundColor(colors.textMuted)
                                RoundedRectangle(cornerRadius: theme.layout.cornerRadiusSM)
                                    .fill(
                                        LinearGradient(
                                            colors: [colors.primary, colors.accent],
                                            startPoint: .bottom, endPoint: .top
                                        )
                                    )
                                    .frame(height: CGFloat(point.value / maxValue) * 120)
                                Text(point.label)
                                    .font(theme.typography.captionFont)
                                    .foregroundColor(colors.textSecondary)
                            }
                            .frame(maxWidth: .infinity)
                        }
                    }
                    .frame(height: 160)
                    .padding(theme.layout.spacingMD)
                    .background(colors.surface)
                    .cornerRadius(theme.layout.cornerRadiusMD)
                }
            }
            ```

            For Brutalism: use `Rectangle()` (no radius). For Futuristic: add a neon \
            glow `.shadow(color: colors.primary.opacity(0.5), radius: 8)` to each bar.
            """,
            templateID: "dashboard",
            themeIDs: [],
            category: .layout,
            tags: ["chart", "bar", "visualization", "themed"],
            relatedPromptIDs: ["dashboard-skeleton-loading", "shopping-pull-refresh"]
        ),
    ]}

    // MARK: - Theme-Specific Prompts
    private var themeSpecificPrompts: [AIPrompt] {[
        AIPrompt(
            id: "theme-glassmorphism-surface",
            title: "Glassmorphism Surface Card",
            summary: "Frosted-glass card using `.ultraThinMaterial` and a colored border gradient.",
            promptText: """
            Apply a glassmorphism surface to any card when the Glassmorphism theme is active:

            ```swift
            struct GlassCard<Content: View>: View {
                @Environment(\\.appTheme) private var theme
                @Environment(\\.colorScheme) private var colorScheme
                @ViewBuilder var content: () -> Content

                var body: some View {
                    content()
                        .padding(theme.layout.spacingMD)
                        .background(.ultraThinMaterial)
                        .cornerRadius(theme.layout.cornerRadiusLG)
                        .overlay(
                            RoundedRectangle(cornerRadius: theme.layout.cornerRadiusLG)
                                .stroke(
                                    LinearGradient(
                                        colors: [
                                            theme.effectiveColors(for: colorScheme).accent.opacity(0.6),
                                            theme.effectiveColors(for: colorScheme).primary.opacity(0.2)
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ),
                                    lineWidth: theme.layout.strokeWidth
                                )
                        )
                        .shadow(
                            color: theme.effectiveColors(for: colorScheme).primary.opacity(0.15),
                            radius: theme.layout.shadowRadius * 2,
                            x: 0, y: 4
                        )
                }
            }
            ```

            Use this in lieu of `ThemedCard` when the active theme is Glassmorphism. \
            Detect via `theme.id == "glassmorphism"` or use a protocol extension.
            """,
            templateID: nil,
            themeIDs: ["glassmorphism"],
            category: .theming,
            tags: ["glassmorphism", "material", "blur", "gradient-border"],
            relatedPromptIDs: ["onboarding-paging-futuristic", "theme-all-preview"]
        ),
        AIPrompt(
            id: "theme-neumorphism-button",
            title: "Neumorphic Button with Inset/Outset Shadow",
            summary: "Soft push-button effect using dual shadows on the Neumorphism theme.",
            promptText: """
            Build a neumorphic button with raised/pressed shadow states:

            ```swift
            struct NeumorphicButton: View {
                @Environment(\\.appTheme) private var theme
                @Environment(\\.colorScheme) private var colorScheme
                @State private var isPressed = false
                let title: String
                let action: () -> Void

                private var bg: Color {
                    theme.effectiveColors(for: colorScheme).background
                }

                var body: some View {
                    Button(action: action) {
                        Text(title)
                            .font(theme.typography.labelFont)
                            .foregroundColor(theme.effectiveColors(for: colorScheme).textPrimary)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 14)
                            .background(bg)
                            .cornerRadius(theme.layout.cornerRadiusLG)
                            // Raised state: light shadow top-left, dark shadow bottom-right
                            .shadow(color: .white.opacity(isPressed ? 0 : 0.8), radius: isPressed ? 0 : 8, x: -4, y: -4)
                            .shadow(color: Color(.sRGB, red: 0.7, green: 0.7, blue: 0.7, opacity: isPressed ? 0 : 0.5), radius: isPressed ? 0 : 8, x: 4, y: 4)
                            // Pressed state: inset shadows (overlay rings)
                            .overlay(
                                isPressed
                                ? RoundedRectangle(cornerRadius: theme.layout.cornerRadiusLG)
                                    .stroke(Color.white.opacity(0.7), lineWidth: 1)
                                    .blur(radius: 1)
                                    .offset(x: -1, y: -1)
                                : nil
                            )
                    }
                    .buttonStyle(.plain)
                    .scaleEffect(isPressed ? 0.97 : 1.0)
                    .animation(.easeInOut(duration: 0.12), value: isPressed)
                    .simultaneousGesture(
                        DragGesture(minimumDistance: 0)
                            .onChanged { _ in isPressed = true }
                            .onEnded { _ in isPressed = false }
                    )
                }
            }
            ```
            """,
            templateID: nil,
            themeIDs: ["neumorphism"],
            category: .theming,
            tags: ["neumorphism", "shadow", "button", "pressed-state"],
            relatedPromptIDs: ["theme-glassmorphism-surface", "theme-all-preview"]
        ),
        AIPrompt(
            id: "theme-all-preview",
            title: "Theme Preview Screen Prompt",
            summary: "Comprehensive prompt for building the Theme Preview screen showing all component variants.",
            promptText: """
            Build a `ThemePreviewView` that showcases all component variants for the \
            currently active theme. The screen must:

            1. **Header** – Theme name (titleFont), description (bodyFont), palette row \
               of 7 color swatches (background, surface, primary, secondary, accent, \
               success, error) each 40×40 pt with the token name in captionFont below.

            2. **Typography section** – Text samples for titleFont, headlineFont, \
               bodyFont, captionFont, and monoFont, all using `colors.textPrimary`.

            3. **Button row** – Primary, Secondary, Ghost, and Destructive `ThemedButton` \
               variants side by side (or vertically on small screens).

            4. **Text field** – A `ThemedTextField` with placeholder "Sample input…" \
               wired to a local `@State` string.

            5. **Card sample** – A `ThemedCard` containing a two-line title + body \
               and a secondary action link.

            6. **List row sample** – Three `ThemedListRow` entries with SF Symbol icons.

            7. **Light / Dark toggle** – A `Picker` (segmented) that updates \
               `ThemeManager.shared.colorSchemeOverride`.

            8. **Theme selector** – A horizontal `ScrollView` of tappable theme tiles \
               (name + colored circle) that call `themeManager.select(theme:)`.

            All sections are separated by `Divider()` styled with `colors.border`. \
            The entire view is wrapped in a `ScrollView` with `colors.background` as \
            the background. Each section header uses `headlineFont` + `colors.textPrimary`.
            """,
            templateID: nil,
            themeIDs: [],
            category: .theming,
            tags: ["preview", "showcase", "all-themes", "components"],
            relatedPromptIDs: ["settings-theme-picker", "settings-dark-mode-toggle"]
        ),
    ]}

    // MARK: - Cross-Cutting Prompts
    private var crossCuttingPrompts: [AIPrompt] {[
        AIPrompt(
            id: "interaction-swipe-actions",
            title: "Swipe Actions on List Rows",
            summary: "Leading and trailing swipe actions styled with the active theme.",
            promptText: """
            Add swipe actions to any `List` or `ForEach` inside a `List`:

            ```swift
            ForEach(items) { item in
                ThemedListRow(item: item)
                    .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                        Button(role: .destructive) {
                            viewModel.delete(item)
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                        .tint(theme.effectiveColors(for: colorScheme).error)
                    }
                    .swipeActions(edge: .leading) {
                        Button {
                            viewModel.favorite(item)
                        } label: {
                            Label("Favorite", systemImage: "star.fill")
                        }
                        .tint(theme.effectiveColors(for: colorScheme).warning)
                    }
                    .contextMenu {
                        Button("Share", systemImage: "square.and.arrow.up") { }
                        Button("Copy", systemImage: "doc.on.doc") { }
                        Divider()
                        Button("Delete", systemImage: "trash", role: .destructive) {
                            viewModel.delete(item)
                        }
                    }
            }
            ```

            Swipe action button background colors use the theme's semantic tokens \
            (`error`, `warning`, `success`) for consistent UX across themes.
            """,
            templateID: nil,
            themeIDs: [],
            category: .interaction,
            tags: ["swipe", "contextMenu", "list", "delete", "favorite"],
            relatedPromptIDs: ["shopping-grid-list-toggle", "interaction-drag"]
        ),
        AIPrompt(
            id: "interaction-drag",
            title: "Drag & Drop Reordering",
            summary: "Reorder list items with long-press drag using the onMove modifier.",
            promptText: """
            Enable drag-to-reorder in a `List` with `.onMove`:

            ```swift
            @State private var items: [Item] = Item.samples

            List {
                ForEach(items) { item in
                    ThemedListRow(item: item)
                }
                .onMove { from, to in
                    items.move(fromOffsets: from, toOffset: to)
                }
            }
            .toolbar { EditButton() }
            ```

            For a custom drag handle instead of the system grip, use:
            ```swift
            HStack {
                Image(systemName: "line.3.horizontal")
                    .foregroundColor(colors.textMuted)
                    .font(.system(size: 18, weight: .medium))
                    .padding(.trailing, 8)
                ThemedListRow(item: item)
            }
            ```

            Accessibility: add `.accessibilityAction(named: "Move Up") { ... }` \
            and `.accessibilityAction(named: "Move Down") { ... }` for VoiceOver users.
            """,
            templateID: nil,
            themeIDs: [],
            category: .interaction,
            tags: ["drag", "reorder", "onMove", "List", "accessibility"],
            relatedPromptIDs: ["interaction-swipe-actions", "nav-deep-link"]
        ),
        AIPrompt(
            id: "nav-deep-link",
            title: "NavigationStack Deep Linking",
            summary: "Push directly to any template or nested route using NavigationPath.",
            promptText: """
            Push to any route using the `AppRoute` enum and a shared `NavigationPath`:

            ```swift
            // From anywhere with access to the path binding:
            path.append(AppRoute.templateDetail(TemplateInfo.all[0]))
            path.append(AppRoute.shopping)

            // From a widget or URL:
            .onOpenURL { url in
                if url.host == "template", let id = url.pathComponents.last {
                    if let info = TemplateInfo.all.first(where: { $0.id == id }) {
                        path.append(AppRoute.templateDetail(info))
                    }
                }
            }
            ```

            Add `NavigationPath` to the environment for app-wide deep link support:
            ```swift
            // In App.swift:
            @State private var path = NavigationPath()

            WindowGroup {
                AppRouter(path: $path)
                    .onOpenURL { url in handleDeepLink(url, path: &path) }
            }
            ```

            The `AppRoute` enum already conforms to `Hashable`, so it works with \
            `NavigationStack(path:)` out of the box.
            """,
            templateID: nil,
            themeIDs: [],
            category: .navigation,
            tags: ["NavigationStack", "deep-link", "route", "URL"],
            relatedPromptIDs: ["interaction-drag", "auth-async-login"]
        ),
        AIPrompt(
            id: "accessibility-dynamic-type",
            title: "Dynamic Type & VoiceOver Support",
            summary: "Make all templates adapt to Dynamic Type sizes and expose VoiceOver labels.",
            promptText: """
            Ensure Dynamic Type scaling and VoiceOver labels across all templates:

            **Dynamic Type:**
            ```swift
            // Replace fixed-size fonts with scaled equivalents:
            .font(.body)          // scales automatically
            .font(.title2)        // scales automatically

            // Or scale custom sizes:
            @ScaledMetric(relativeTo: .body) var iconSize: CGFloat = 24
            Image(systemName: "star").font(.system(size: iconSize))

            // Limit line count only where layout requires it:
            .lineLimit(isAccessibilityCategory ? nil : 2)
            .environment(\\.sizeCategory, .accessibilityExtraLarge) // for previews
            ```

            **VoiceOver:**
            ```swift
            // Combine label + value:
            StatCard(stat: stat)
                .accessibilityElement(children: .combine)
                .accessibilityLabel("\\(stat.title): \\(stat.value), \\(stat.change)")

            // Buttons:
            ThemedButton("Delete") { }
                .accessibilityLabel("Delete item")
                .accessibilityHint("Removes this item permanently")

            // Images:
            Image(systemName: "star.fill")
                .accessibilityLabel("Favorited")
                .accessibilityHidden(false)
            ```

            Run the Accessibility Inspector (Xcode → Open Developer Tool) to audit \
            every template screen.
            """,
            templateID: nil,
            themeIDs: [],
            category: .accessibility,
            tags: ["Dynamic Type", "VoiceOver", "accessibility", "a11y"],
            relatedPromptIDs: ["interaction-drag", "interaction-swipe-actions"]
        ),
        AIPrompt(
            id: "combining-onboarding-auth",
            title: "Combine: Onboarding → Authentication Flow",
            summary: "Chain the Onboarding and Authentication templates into a single first-launch flow.",
            promptText: """
            Wire Onboarding directly into Authentication for a seamless first-launch experience.

            **AppRouter change:**
            ```swift
            // Track whether onboarding has been completed:
            @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false

            var body: some View {
                NavigationStack(path: $path) {
                    if hasCompletedOnboarding {
                        HomeView(path: $path)
                    } else {
                        OnboardingView {
                            // On complete: mark done, push auth
                            hasCompletedOnboarding = true
                            path.append(AppRoute.authentication)
                        }
                    }
                    // ... navigationDestinations
                }
            }
            ```

            **Onboarding last page CTA:**
            The "Get Started" button calls `onComplete()`, which the router handles \
            by appending `.authentication` to the path. The user sees a push transition \
            from the last onboarding page directly into the login screen.

            **After successful login:**
            ```swift
            // In AuthViewModel:
            if isAuthenticated {
                path.removeLast(path.count) // pop everything → home
            }
            ```

            Both templates keep their independent theme environment, so switching \
            the theme mid-flow updates both screens instantly.
            """,
            templateID: nil,
            themeIDs: [],
            category: .combining,
            tags: ["combine", "onboarding", "auth", "flow", "AppStorage"],
            relatedPromptIDs: ["onboarding-paging-minimal", "auth-async-login", "nav-deep-link"]
        ),
        AIPrompt(
            id: "combining-dashboard-shopping",
            title: "Combine: Dashboard + Shopping Cart",
            summary: "Surface cart totals and quick-add actions on the Dashboard from the Shopping template.",
            promptText: """
            Share cart state between the Shopping and Dashboard templates via an \
            `@EnvironmentObject` cart store:

            ```swift
            // CartStore.swift (in Shared/):
            @MainActor
            final class CartStore: ObservableObject {
                @Published var items: [CartItem] = []
                var totalCount: Int { items.reduce(0) { $0 + $1.quantity } }
                var totalPrice: Double { items.reduce(0) { $0 + $1.product.price * Double($1.quantity) } }
                func add(_ product: Product) { /* ... */ }
            }

            // App.swift:
            @StateObject private var cartStore = CartStore()
            WindowGroup {
                ContentView()
                    .environmentObject(cartStore)
                    .environmentObject(themeManager)
            }
            ```

            In `DashboardView`, add a stat card that reads from `cartStore`:
            ```swift
            @EnvironmentObject var cartStore: CartStore

            DashboardStat(
                title: "Cart Items",
                value: "\\(cartStore.totalCount)",
                systemImage: "bag.fill",
                change: String(format: "$%.2f", cartStore.totalPrice),
                isPositive: true
            )
            ```

            The cart badge on the Dashboard uses `colors.accent` from the active \
            theme, so it remains visually consistent across all 10 themes.
            """,
            templateID: nil,
            themeIDs: [],
            category: .combining,
            tags: ["combine", "cart", "EnvironmentObject", "shared-state", "dashboard"],
            relatedPromptIDs: ["shopping-pull-refresh", "dashboard-skeleton-loading"]
        ),
    ]}
}
