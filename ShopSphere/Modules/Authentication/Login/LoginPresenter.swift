import Combine
import Foundation

// MARK: - Login Presenter

/// Owns the Login screen state and coordinates authentication with the Interactor.
@MainActor
final class LoginPresenter: ObservableObject {

    // MARK: View State

    @Published var username = ""
    @Published var password = ""

    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?
    @Published private(set) var currentUser: AuthUserDTO?

    // MARK: Dependencies

    private let interactor: LoginInteractor
    private let onSuccess: () -> Void

    private var cancellables = Set<AnyCancellable>()

    // MARK: Initialization

    init(
        interactor: LoginInteractor,
        onSuccess: @escaping () -> Void
    ) {
        self.interactor = interactor
        self.onSuccess = onSuccess
    }

    // MARK: User Actions

    /// Signs in, validates the saved access token with /auth/me, then enters the app.
    func login() {
        let trimmedUsername = username.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedUsername.isEmpty, !password.isEmpty else {
            errorMessage = AppStrings.Authentication.emptyCredentials
            return
        }

        isLoading = true
        errorMessage = nil

        interactor.login(username: trimmedUsername, password: password)
            .flatMap { [interactor] _ in
                interactor.currentUser()
            }
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    guard let self else { return }
                    self.isLoading = false

                    if case .failure(let error) = completion {
                        self.errorMessage = error.localizedDescription
                    }
                },
                receiveValue: { [weak self] user in
                    self?.currentUser = user
                    self?.onSuccess()
                }
            )
            .store(in: &cancellables)
    }
}
