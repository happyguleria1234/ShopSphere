import SwiftUI

// MARK: - Login Builder

/// Creates the Login VIPER module and injects its dependencies.
enum LoginBuilder {

    /// Builds the Login screen with its Presenter and Interactor.
    @MainActor static func build(onSuccess: @escaping () -> Void) -> some View {

        let interactor = LoginInteractor()

        let presenter = LoginPresenter(
            interactor: interactor,
            onSuccess: onSuccess
        )

        return LoginView(presenter: presenter)
    }
}
