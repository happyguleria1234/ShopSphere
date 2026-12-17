import Foundation

// MARK: - App Strings

/// Central source for user-facing text displayed throughout ShopSphere.
enum AppStrings {

    enum Common {
        static let appName = "ShopSphere"
        static let continueTitle = "Continue"
        static let cancel = "Cancel"
        static let retry = "Try Again"
        static let ok = "OK"
    }

    enum Loading {
        static let general = "Please wait..."
        static let signingIn = "Signing you in..."
        static let loadingData = "Loading data..."
        static let submitting = "Submitting..."
    }

    enum Authentication {
        static let welcomeBack = "Welcome back"
        static let signInSubtitle = "Please fill E-mail & password to login your \n Shopy application account."
        static let usernamePlaceholder = "Username"
        static let passwordPlaceholder = "Password"
        static let signIn = "Sign In"
        static let emptyCredentials = "Please enter your username and password."
        static let loginFailed = "We couldn't sign you in. Please check your details and try again."
        static let loginSucceeded = "You have signed in successfully."
    }

    enum Validation {
        static let requiredField = "This field is required."
        static let invalidEmail = "Please enter a valid email address."
        static let passwordRequired = "Please enter your password."
        static let usernameRequired = "Please enter your username."
    }

    enum Network {
        static let invalidResponse = "The server returned an invalid response."
        static let noInternet = "Please check your internet connection and try again."
        static let requestFailed = "We couldn't complete your request. Please try again."
        static let decodingFailed = "We couldn't read the server response."
        static let requestEncodingFailed = "We couldn't prepare the request."
        static let invalidCredentials = "The username or password you entered is incorrect."
        static let unauthorized = "Your session has expired. Please sign in again."
        static let forbidden = "You don't have permission to perform this action."
        static let notFound = "The requested information couldn't be found."
        static let serverError = "Something went wrong on the server. Please try again later."
        static let tokenStorageFailed = "We couldn't securely save your sign-in session."

        static func message(for statusCode: Int) -> String {
            switch statusCode {
            case 401: return unauthorized
            case 403: return forbidden
            case 404: return notFound
            case 500...599: return serverError
            default: return requestFailed
            }
        }
    }

    enum API {
        static let authenticationUnavailable = "The sign-in service is currently unavailable."
        static let unexpectedResponse = "The server returned an unexpected response."
    }
}
