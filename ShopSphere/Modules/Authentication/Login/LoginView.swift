import SwiftUI
struct LoginView: View {
    @StateObject private var presenter: LoginPresenter
    init(presenter: LoginPresenter) { _presenter = StateObject(wrappedValue: presenter) }
    var body: some View {
        VStack(alignment: .leading, spacing: 22) {
            Spacer()
            VStack(alignment: .leading, spacing: 8) {
                Text("Welcome back").font(.system(size: 32, weight: .bold)).foregroundStyle(AppColors.primary)
                Text("Sign in to continue shopping.").font(.subheadline).foregroundStyle(AppColors.secondaryText)
            }
            VStack(spacing: 14) {
                TextField("Username", text: $presenter.username).textInputAutocapitalization(.never)
                    .autocorrectionDisabled().textContentType(.username).padding().background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                SecureField("Password", text: $presenter.password).textContentType(.password)
                    .padding().background(.white).clipShape(RoundedRectangle(cornerRadius: 12))
            }
            if let message = presenter.errorMessage { Text(message).font(.footnote).foregroundStyle(.red) }
            Button(action: presenter.login) {
                Group {
                    if presenter.isLoading { ProgressView().tint(.white) }
                    else { Text("Sign In").fontWeight(.semibold) }
                }.frame(maxWidth: .infinity).padding(.vertical, 16).foregroundStyle(.white)
                    .background(AppColors.accent).clipShape(RoundedRectangle(cornerRadius: 12))
            }.disabled(presenter.isLoading)
            Spacer()
        }.padding(24).background(AppColors.background.ignoresSafeArea())
    }
}
