import SwiftUI
enum LoginBuilder {
    static func build(onSuccess: @escaping () -> Void) -> some View {
        LoginView(presenter: LoginPresenter(interactor: LoginInteractor(), onSuccess: onSuccess))
    }
}
