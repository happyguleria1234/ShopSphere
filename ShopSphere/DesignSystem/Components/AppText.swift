import SwiftUI

// MARK: - App Text Style

/// Centralized typography and layout configuration for ShopSphere text.
struct AppTextStyle {

    // MARK: Typography

    var font: Font = .body
    var color: Color = AppTheme.Colors.primary
    var weight: Font.Weight? = nil
    var isBold = false
    var isItalic = false

    // MARK: Alignment and Wrapping

    var alignment: TextAlignment = .leading
    var lineLimit: Int? = nil
    var minimumScaleFactor: CGFloat = 1
    var allowsTightening = false
    var truncationMode: Text.TruncationMode = .tail
    var fixedSizeHorizontal = false
    var fixedSizeVertical = false

    // MARK: Text Decoration and Spacing

    var lineSpacing: CGFloat = 0
    var tracking: CGFloat = 0
    var kerning: CGFloat = 0
    var baselineOffset: CGFloat = 0
    var isUnderlined = false
    var isStrikethrough = false
    var textCase: Text.Case? = nil

    // MARK: Layout

    var maxWidth: CGFloat? = nil
}

// MARK: - App Text

/// Reusable text component with configurable typography, alignment, wrapping, and decoration.
struct AppText: View {

    // MARK: Properties

    let title: String
    var style: AppTextStyle = AppTextStyle()

    // MARK: View Body

    var body: some View {
        Text(title)
            .font(style.font)
            .fontWeight(style.weight)
            .bold(style.isBold)
            .italic(style.isItalic)
            .foregroundStyle(style.color)
            .multilineTextAlignment(style.alignment)
            .lineLimit(style.lineLimit)
            .minimumScaleFactor(style.minimumScaleFactor)
            .allowsTightening(style.allowsTightening)
            .truncationMode(style.truncationMode)
            .fixedSize(
                horizontal: style.fixedSizeHorizontal,
                vertical: style.fixedSizeVertical
            )
            .lineSpacing(style.lineSpacing)
            .tracking(style.tracking)
            .kerning(style.kerning)
            .baselineOffset(style.baselineOffset)
            .underline(style.isUnderlined)
            .strikethrough(style.isStrikethrough)
            .textCase(style.textCase)
            .frame(maxWidth: style.maxWidth, alignment: frameAlignment)
    }

    // MARK: Private Helpers

    private var frameAlignment: Alignment {
        switch style.alignment {
        case .leading:
            return .leading
        case .center:
            return .center
        case .trailing:
            return .trailing
        }
    }
}
