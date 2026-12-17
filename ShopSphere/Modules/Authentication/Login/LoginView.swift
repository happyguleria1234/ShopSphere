import SwiftUI

// MARK: - Login View

/// Displays the login form and forwards user actions to LoginPresenter.
struct LoginView: View {

    @StateObject private var presenter: LoginPresenter

    // MARK: Initialization

    init(presenter: LoginPresenter) {
        _presenter = StateObject(wrappedValue: presenter)
    }

    // MARK: Text Field Styling

    /// Shared appearance for the username and password inputs.
    private var loginTextFieldStyle: AppTextFieldStyle {
        AppTextFieldStyle(
            backgroundColor: .white,
            textColor: AppColors.primary,
            placeholderColor: AppColors.secondaryText,
            borderColor: AppColors.secondaryText.opacity(0.25),
            cornerRadius: 12,
            borderWidth: 1,
            backgroundOpacity: 1,
            horizontalPadding: 16,
            verticalPadding: 16,
            font: .body
        )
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
                AppTextField(
                    title: "Username",
                    text: $presenter.username,
                    style: loginTextFieldStyle,
                    textContentType: .username,
                    autocapitalization: .never,
                    disablesAutocorrection: true
                )

                AppTextField(
                    title: "Password",
                    text: $presenter.password,
                    type: .secure,
                    style: loginTextFieldStyle,
                    textContentType: .password
                )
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
