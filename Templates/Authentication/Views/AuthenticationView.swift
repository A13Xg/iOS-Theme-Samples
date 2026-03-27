import SwiftUI

struct AuthenticationView: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    @StateObject private var viewModel = AuthViewModel()

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var typography: ThemeTypography { theme.typography }
    private var layout: ThemeLayout { theme.layout }

    var body: some View {
        ScrollView {
            VStack(spacing: layout.spacingLG) {
                // Header
                VStack(spacing: layout.spacingSM) {
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(colors.primary)

                    Text(viewModel.isSignUpMode ? "Create Account" : "Welcome Back")
                        .font(typography.titleFont)
                        .foregroundColor(colors.textPrimary)

                    Text(viewModel.isSignUpMode ? "Join to explore all templates" : "Sign in to your account")
                        .font(typography.bodyFont)
                        .foregroundColor(colors.textSecondary)
                }
                .padding(.top, layout.spacingXL)

                // Error message
                if let error = viewModel.error {
                    HStack {
                        Image(systemName: "exclamationmark.triangle.fill")
                        Text(error.errorDescription ?? "An error occurred")
                            .font(typography.captionFont)
                    }
                    .foregroundColor(colors.error)
                    .padding(layout.spacingMD)
                    .background(colors.error.opacity(0.1))
                    .cornerRadius(layout.cornerRadiusMD)
                }

                // Form fields
                VStack(spacing: layout.spacingMD) {
                    if viewModel.isSignUpMode {
                        ThemedTextField("Full Name", text: $viewModel.signUpCredentials.name, systemImage: "person")
                    }

                    ThemedTextField(
                        "Email",
                        text: viewModel.isSignUpMode ? $viewModel.signUpCredentials.email : $viewModel.credentials.email,
                        systemImage: "envelope"
                    )
                    .keyboardType(.emailAddress)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)

                    ThemedTextField(
                        "Password",
                        text: viewModel.isSignUpMode ? $viewModel.signUpCredentials.password : $viewModel.credentials.password,
                        systemImage: "lock",
                        isSecure: true
                    )

                    if viewModel.isSignUpMode {
                        ThemedTextField("Confirm Password", text: $viewModel.signUpCredentials.confirmPassword, systemImage: "lock.fill", isSecure: true)
                    }
                }

                // Submit button
                if viewModel.isLoading {
                    ProgressView()
                        .tint(colors.primary)
                        .scaleEffect(1.3)
                        .frame(height: 50)
                } else {
                    ThemedButton(viewModel.isSignUpMode ? "Create Account" : "Sign In") {
                        viewModel.submit()
                    }
                    .disabled(!viewModel.canSubmit)
                    .opacity(viewModel.canSubmit ? 1 : 0.6)
                }

                // Toggle mode
                Button {
                    viewModel.toggleMode()
                } label: {
                    HStack(spacing: 4) {
                        Text(viewModel.isSignUpMode ? "Already have an account?" : "Don't have an account?")
                            .foregroundColor(colors.textSecondary)
                        Text(viewModel.isSignUpMode ? "Sign In" : "Sign Up")
                            .foregroundColor(colors.primary)
                    }
                    .font(typography.labelFont)
                }

                // Success state
                if viewModel.isAuthenticated {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                        Text("Authentication successful!")
                    }
                    .foregroundColor(colors.success)
                    .font(typography.bodyFont)
                    .transition(.scale.combined(with: .opacity))
                }
            }
            .padding(layout.spacingMD)
        }
        .background(colors.background.ignoresSafeArea())
        .animation(.easeInOut(duration: 0.3), value: viewModel.isSignUpMode)
        .animation(.easeInOut(duration: 0.2), value: viewModel.isAuthenticated)
    }
}
