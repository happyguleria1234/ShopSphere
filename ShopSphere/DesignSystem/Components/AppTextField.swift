import SwiftUI
import UIKit

// MARK: - App Text Field Style

/// Holds the visual configuration shared by all ShopSphere text fields.
struct AppTextFieldStyle {

    // MARK: Colors

    var backgroundColor: Color = AppTheme.Colors.surface
    var textColor: Color = AppTheme.Colors.primary
    var placeholderColor: Color = AppTheme.Colors.secondaryText
    var borderColor: Color = AppTheme.Colors.border

    // MARK: Shape and Opacity

    var cornerRadius: CGFloat = AppTheme.Shape.cornerRadius
    var borderWidth: CGFloat = 1
    var backgroundOpacity: Double = 1

    // MARK: Spacing and Typography

    var horizontalPadding: CGFloat = AppTheme.Spacing.fieldHorizontalPadding
    var verticalPadding: CGFloat = AppTheme.Spacing.fieldVerticalPadding
    var font: Font = AppTheme.Typography.input
}

// MARK: - App Text Field

/// A reusable text input that supports both regular and secure entry.
struct AppTextField: View {

    // MARK: Input Configuration

    enum FieldType {
        case text
        case secure
    }

    // MARK: Properties

    let title: String
    @Binding var text: String

    var type: FieldType = .text
    var style: AppTextFieldStyle = AppTextFieldStyle()

    var keyboardType: UIKeyboardType = .default
    var textContentType: UITextContentType? = nil
    var autocapitalization: TextInputAutocapitalization = .sentences
    var disablesAutocorrection = false

    // MARK: View Body

    var body: some View {
        Group {
            switch type {
            case .text:
                textInput
            case .secure:
                secureInput
            }
        }
        .font(style.font)
        .foregroundStyle(style.textColor)
        .textInputAutocapitalization(autocapitalization)
        .autocorrectionDisabled(disablesAutocorrection)
        .keyboardType(keyboardType)
        .textContentType(textContentType)
        .padding(.horizontal, style.horizontalPadding)
        .padding(.vertical, style.verticalPadding)
        .background(
            RoundedRectangle(cornerRadius: style.cornerRadius)
                .fill(style.backgroundColor.opacity(style.backgroundOpacity))
        )
        .overlay {
            RoundedRectangle(cornerRadius: style.cornerRadius)
                .stroke(style.borderColor, lineWidth: style.borderWidth)
        }
    }

    // MARK: Text Input

    private var textInput: some View {
        TextField(
            "",
            text: $text,
            prompt: Text(title).foregroundColor(style.placeholderColor)
        )
    }

    // MARK: Secure Input

    private var secureInput: some View {
        SecureField(
            "",
            text: $text,
            prompt: Text(title).foregroundColor(style.placeholderColor)
        )
    }
}
