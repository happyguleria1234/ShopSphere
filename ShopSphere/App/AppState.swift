import Combine
import Foundation

// MARK: - App State

/// Stores the high-level navigation state shared by the application.
@MainActor
final class AppState: ObservableObject {

    // MARK: App Routes

    /// Represents the main screens controlled by the app shell.
    enum Route {
        case splash
        case login
        case home
    }

    // MARK: Published State

    @Published var route: Route = .splash

    // MARK: Navigation Actions

    /// Navigates from the splash screen to login.
    func showLogin() {
        route = .login
    }

    /// Navigates to the main shopping experience after authentication.
    func showHome() {
        route = .home
    }
}
