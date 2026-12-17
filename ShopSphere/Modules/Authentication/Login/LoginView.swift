import SwiftUI

// MARK: - Login View

/// Displays the login form and forwards user actions to LoginPresenter.
struct LoginView: View {

    @StateObject private var presenter: LoginPresenter

    // MARK: Initialization

    init(presenter: LoginPresenter) {
        _presenter = StateObject(wrappedValue: presenter)
    }

    // MARK: View Body

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {

            Spacer()

            // MARK: Header

            VStack(alignment: .leading, spacing: 8) {
                Text("Welcome back")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundStyle(AppColors.primary)

                Text("Sign in to continue shopping.")
                    .font(.subheadline)
                    .foregroundStyle(AppColors.secondaryText)
            }

            // MARK: Input Fields

            VStack(spacing: 14) {
                TextField("Username", text: $presenter.username)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .textContentType(.username)
                    .padding()
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                SecureField("Password", text: $presenter.password)
                    .textContentType(.password)
                    .padding()
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            // MARK: Error Message

            if let message = presenter.errorMessage {
                Text(message)
                    .font(.footnote)
                    .foregroundStyle(.red)
            }

            // MARK: Sign In Button

            Button(action: presenter.login) {
                Group {
                    if presenter.isLoading {
                        ProgressView()
                            .tint(.white)
                    } else {
                        Text("Sign In")
                            .fontWeight(.semibold)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .foregroundStyle(.white)
                .background(AppColors.accent)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .disabled(presenter.isLoading)

            Spacer()
        }
        .padding(24)
        .background(AppColors.background.ignoresSafeArea())
    }
}
