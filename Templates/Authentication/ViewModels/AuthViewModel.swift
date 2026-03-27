import SwiftUI
import Combine

@MainActor
final class AuthViewModel: ObservableObject {
    @Published var credentials = LoginCredentials()
    @Published var signUpCredentials = SignUpCredentials()
    @Published var isSignUpMode: Bool = false
    @Published var isLoading: Bool = false
    @Published var error: AuthError? = nil
    @Published var isAuthenticated: Bool = false

    var canSubmit: Bool {
        isSignUpMode ? signUpCredentials.isFormValid : credentials.isFormValid
    }

    func submit() {
        guard canSubmit else { return }
        error = nil
        isLoading = true

        Task {
            do {
                try await simulateAuth()
                isAuthenticated = true
            } catch let authError as AuthError {
                self.error = authError
            } catch {
                self.error = .networkError
            }
            isLoading = false
        }
    }

    func toggleMode() {
        isSignUpMode.toggle()
        error = nil
    }

    func clearError() {
        error = nil
    }

    private func simulateAuth() async throws {
        try await Task.sleep(nanoseconds: 1_500_000_000)
        // Simulate occasional error for demo purposes
        if credentials.email.lowercased() == "error@test.com" {
            throw AuthError.invalidCredentials
        }
    }
}
