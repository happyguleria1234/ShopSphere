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

    // MARK: Dependencies

    private let authInteractor: LoginInteractor
    private let tokenStore: TokenStoreProtocol
    private var cancellables = Set<AnyCancellable>()

    // MARK: Published State

    @Published var route: Route = .splash

    // MARK: Initialization

    init(
        authInteractor: LoginInteractor = LoginInteractor(),
        tokenStore: TokenStoreProtocol = KeychainTokenStore()
    ) {
        self.authInteractor = authInteractor
        self.tokenStore = tokenStore
    }

    // MARK: Session Restoration

    /// Restores an existing session before deciding which screen to display.
    ///
    /// A saved access token is validated with the authentication endpoint.
    /// The interactor automatically attempts one refresh if the access token has expired.
    func restoreSession() {
        guard tokenStore.accessToken() != nil else {
            showLogin()
            return
        }

        authInteractor.currentUser()
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    guard let self else { return }

                    if case .failure(let error) = completion {
                        // Clear credentials only when the server rejects the session.
                        if case .invalidCredentials = error {
                            self.authInteractor.logout()
                        }

                        self.showLogin()
                    }
                },
                receiveValue: { [weak self] _ in
                    self?.showHome()
                }
            )
            .store(in: &cancellables)
    }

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
