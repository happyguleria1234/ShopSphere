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
            backgroundColor: AppTheme.Colors.surface,
            textColor: AppTheme.Colors.primary,
            placeholderColor: AppTheme.Colors.secondaryText,
            borderColor: AppTheme.Colors.border,
            cornerRadius: AppTheme.Shape.cornerRadius,
            borderWidth: 1,
            backgroundOpacity: 1,
            horizontalPadding: AppTheme.Spacing.fieldHorizontalPadding,
            verticalPadding: AppTheme.Spacing.fieldVerticalPadding,
            font: AppTheme.Typography.input
        )
    }

    // MARK: View Body

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Spacer()

            // MARK: Header

            VStack(alignment: .leading, spacing: 8) {
                AppText(
                    title: AppStrings.Authentication.welcomeBack,
                    style: AppTextStyle(
                        font: .system(size: 32, weight: .bold),
                        color: AppTheme.Colors.primary,
                        weight: .bold
                    )
                )

                AppText(
                    title: AppStrings.Authentication.signInSubtitle,
                    style: AppTextStyle(
                        font: .subheadline,
                        color: AppTheme.Colors.secondaryText
                    )
                )
            }

            // MARK: Input Fields

            VStack(spacing: 14) {
                AppTextField(
                    title: AppStrings.Authentication.usernamePlaceholder,
                    text: $presenter.username,
                    style: loginTextFieldStyle,
                    textContentType: .username,
                    autocapitalization: .never,
                    disablesAutocorrection: true
                )

                AppTextField(
                    title: AppStrings.Authentication.passwordPlaceholder,
                    text: $presenter.password,
                    type: .secure,
                    style: loginTextFieldStyle,
                    textContentType: .password
                )
            }

            // MARK: Error Message

            if let message = presenter.errorMessage {
                AppText(
                    title: message,
                    style: AppTextStyle(
                        font: .footnote,
                        color: AppTheme.Colors.error
                    )
                )
            }

            // MARK: Sign In Button

            AppButton(
                title: AppStrings.Authentication.signIn,
                action: presenter.login,
                isLoading: presenter.isLoading,
                isDisabled: presenter.isLoading
            )

            Spacer()
        }
        .padding(AppTheme.Spacing.screenPadding)
        .background(AppTheme.Colors.background.ignoresSafeArea())
    }
}
