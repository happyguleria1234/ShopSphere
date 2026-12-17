import Combine
import Foundation
@MainActor final class LoginPresenter: ObservableObject {
    @Published var username = ""
    @Published var password = ""
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?
    private let interactor: LoginInteractor
    private let onSuccess: () -> Void
    init(interactor: LoginInteractor, onSuccess: @escaping () -> Void) {
        self.interactor = interactor; self.onSuccess = onSuccess
    }
    func login() {
        guard !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty, !password.isEmpty else {
            errorMessage = "Please enter your username and password."; return
        }
        isLoading = true; errorMessage = nil
        Task {
            defer { isLoading = false }
            do { _ = try await interactor.login(username: username, password: password); onSuccess() }
            catch { errorMessage = error.localizedDescription }
        }
    }
}
