import SwiftUI

// MARK: - App Button Configuration

/// Configurable appearance for reusable ShopSphere buttons.
struct AppButtonConfiguration {

    // MARK: Colors

    var backgroundColor: Color = AppTheme.Colors.buttonBGColor
    var foregroundColor: Color = AppTheme.Colors.surface
    var borderColor: Color = .clear
    var disabledBackgroundColor: Color = AppTheme.Colors.secondaryText.opacity(0.25)
    var disabledForegroundColor: Color = AppTheme.Colors.secondaryText

    // MARK: Shape and Opacity

    var cornerRadius: CGFloat = AppTheme.Shape.buttonCornerRadius
    var borderWidth: CGFloat = 0
    var backgroundOpacity: Double = 1

    // MARK: Layout and Typography

    var height: CGFloat = 54
    var horizontalPadding: CGFloat = 16
    var font: Font = AppTheme.Typography.button
}

// MARK: - App Button

/// Reusable button with theme-aware styling, loading, and disabled states.
struct AppButton: View {

    // MARK: Properties

    let title: String
    let action: () -> Void

    var isLoading: Bool = false
    var isDisabled: Bool = false
    var configuration: AppButtonConfiguration = AppButtonConfiguration()

    // MARK: View Body

    var body: some View {
        Button(action: action) {
            ZStack {
                AppText(
                    title: title,
                    style: AppTextStyle(
                        font: configuration.font,
                        color: currentForegroundColor,
                        weight: .semibold,
                        alignment: .center
                    )
                )
                .opacity(isLoading ? 0 : 1)

                if isLoading {
                    ProgressView()
                        .tint(currentForegroundColor)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: configuration.height)
            .padding(.horizontal, configuration.horizontalPadding)
            .foregroundStyle(currentForegroundColor)
            .background(
                RoundedRectangle(cornerRadius: configuration.cornerRadius)
                    .fill(currentBackgroundColor.opacity(configuration.backgroundOpacity))
            )
            .overlay {
                RoundedRectangle(cornerRadius: configuration.cornerRadius)
                    .stroke(configuration.borderColor, lineWidth: configuration.borderWidth)
            }
            .contentShape(RoundedRectangle(cornerRadius: configuration.cornerRadius))
        }
        .buttonStyle(.plain)
        .disabled(isDisabled || isLoading)
        .opacity(isDisabled && !isLoading ? 0.8 : 1)
    }

    // MARK: Private Styling

    private var currentBackgroundColor: Color {
        isDisabled ? configuration.disabledBackgroundColor : configuration.backgroundColor
    }

    private var currentForegroundColor: Color {
        isDisabled ? configuration.disabledForegroundColor : configuration.foregroundColor
    }
}
