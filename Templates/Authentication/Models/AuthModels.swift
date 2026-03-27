import Foundation

struct LoginCredentials {
    var email: String = ""
    var password: String = ""

    var isEmailValid: Bool {
        let pattern = #"^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$"#
        return email.range(of: pattern, options: .regularExpression) != nil
    }

    var isPasswordValid: Bool {
        password.count >= 8
    }

    var isFormValid: Bool {
        isEmailValid && isPasswordValid
    }
}

struct SignUpCredentials {
    var name: String = ""
    var email: String = ""
    var password: String = ""
    var confirmPassword: String = ""

    var isNameValid: Bool { !name.trimmingCharacters(in: .whitespaces).isEmpty }
    var isEmailValid: Bool {
        let pattern = #"^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$"#
        return email.range(of: pattern, options: .regularExpression) != nil
    }
    var isPasswordValid: Bool { password.count >= 8 }
    var doPasswordsMatch: Bool { password == confirmPassword }
    var isFormValid: Bool { isNameValid && isEmailValid && isPasswordValid && doPasswordsMatch }
}

enum AuthError: LocalizedError {
    case invalidCredentials
    case networkError
    case emailAlreadyInUse
    case weakPassword

    var errorDescription: String? {
        switch self {
        case .invalidCredentials: return "Invalid email or password. Please try again."
        case .networkError: return "Network error. Please check your connection."
        case .emailAlreadyInUse: return "This email is already registered. Try signing in."
        case .weakPassword: return "Password must be at least 8 characters."
        }
    }
}
