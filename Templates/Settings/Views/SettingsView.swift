import SwiftUI

struct SettingsView: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    @EnvironmentObject var themeManager: ThemeManager
    @StateObject private var viewModel = SettingsViewModel()

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var typography: ThemeTypography { theme.typography }
    private var layout: ThemeLayout { theme.layout }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: layout.spacingMD) {
                    // Profile card
                    ThemedCard {
                        HStack(spacing: layout.spacingMD) {
                            Text(viewModel.profile.avatarInitials)
                                .font(typography.headlineFont)
                                .foregroundColor(.white)
                                .frame(width: 60, height: 60)
                                .background(colors.primary)
                                .clipShape(Circle())

                            VStack(alignment: .leading, spacing: 4) {
                                Text(viewModel.profile.name)
                                    .font(typography.headlineFont)
                                    .foregroundColor(colors.textPrimary)
                                Text(viewModel.profile.email)
                                    .font(typography.captionFont)
                                    .foregroundColor(colors.textSecondary)
                                if !viewModel.profile.bio.isEmpty {
                                    Text(viewModel.profile.bio)
                                        .font(typography.captionFont)
                                        .foregroundColor(colors.textMuted)
                                }
                            }
                            Spacer()
                            Button { viewModel.isEditingProfile = true } label: {
                                Text("Edit")
                                    .font(typography.labelFont)
                                    .foregroundColor(colors.primary)
                            }
                        }
                    }
                    .padding(.horizontal, layout.spacingMD)

                    // Notifications
                    settingsSection(title: "Notifications") {
                        VStack(spacing: 0) {
                            Toggle(isOn: $viewModel.notifications.pushEnabled) {
                                ThemedListRow(title: "Push Notifications", subtitle: "Alerts and updates", systemImage: "bell.fill")
                            }
                            .tint(colors.primary)
                            Divider().padding(.leading, layout.spacingMD)
                            Toggle(isOn: $viewModel.notifications.emailDigest) {
                                ThemedListRow(title: "Email Digest", subtitle: "Weekly summary", systemImage: "envelope.fill")
                            }
                            .tint(colors.primary)
                            Divider().padding(.leading, layout.spacingMD)
                            Toggle(isOn: $viewModel.notifications.marketing) {
                                ThemedListRow(title: "Marketing", subtitle: "Promotions and offers", systemImage: "megaphone.fill")
                            }
                            .tint(colors.primary)
                        }
                    }

                    // Appearance
                    settingsSection(title: "Appearance") {
                        VStack(spacing: 0) {
                            // Theme picker
                            VStack(alignment: .leading, spacing: 8) {
                                ThemedListRow(title: "Theme", systemImage: "paintpalette.fill")
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 8) {
                                        ForEach(themeManager.availableThemes, id: \.id) { t in
                                            Button {
                                                themeManager.select(theme: t)
                                            } label: {
                                                Text(t.name)
                                                    .font(typography.captionFont)
                                                    .padding(.horizontal, 12)
                                                    .padding(.vertical, 6)
                                                    .background(themeManager.currentTheme.id == t.id ? colors.primary : colors.surface)
                                                    .foregroundColor(themeManager.currentTheme.id == t.id ? .white : colors.textSecondary)
                                                    .cornerRadius(layout.cornerRadiusSM)
                                                    .overlay(RoundedRectangle(cornerRadius: layout.cornerRadiusSM).stroke(colors.border, lineWidth: 1))
                                            }
                                            .buttonStyle(.plain)
                                        }
                                    }
                                    .padding(.horizontal, layout.spacingMD)
                                    .padding(.bottom, layout.spacingSM)
                                }
                            }

                            Divider().padding(.leading, layout.spacingMD)

                            // Color scheme
                            Picker("Color Scheme", selection: $themeManager.colorSchemeOverride) {
                                Text("System").tag(Optional<ColorScheme>.none)
                                Text("Light").tag(Optional<ColorScheme>.some(.light))
                                Text("Dark").tag(Optional<ColorScheme>.some(.dark))
                            }
                            .pickerStyle(.segmented)
                            .padding(layout.spacingMD)
                        }
                    }

                    // About
                    settingsSection(title: "About") {
                        VStack(spacing: 0) {
                            ThemedListRow(title: "Version", trailingText: "\(viewModel.appSettings.version) (\(viewModel.appSettings.buildNumber))", systemImage: "info.circle.fill")
                            Divider().padding(.leading, layout.spacingMD)
                            ThemedListRow(title: "Privacy Policy", systemImage: "lock.fill", showChevron: true)
                            Divider().padding(.leading, layout.spacingMD)
                            ThemedListRow(title: "Terms of Service", systemImage: "doc.text.fill", showChevron: true)
                        }
                    }

                    // Sign Out
                    ThemedButton("Sign Out", variant: .destructive) {
                        viewModel.showSignOutAlert = true
                    }
                    .padding(.horizontal, layout.spacingMD)
                    .padding(.bottom, layout.spacingXL)
                }
                .padding(.top, layout.spacingMD)
            }
            .background(colors.background.ignoresSafeArea())
            .navigationTitle("Settings")
            .alert("Sign Out", isPresented: $viewModel.showSignOutAlert) {
                Button("Sign Out", role: .destructive) { viewModel.signOut() }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("Are you sure you want to sign out?")
            }
        }
    }

    private func settingsSection<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: layout.spacingSM) {
            Text(title.uppercased())
                .font(typography.captionFont)
                .foregroundColor(colors.textMuted)
                .padding(.horizontal, layout.spacingMD + 4)

            ThemedCard {
                content()
            }
            .padding(.horizontal, layout.spacingMD)
        }
    }
}
