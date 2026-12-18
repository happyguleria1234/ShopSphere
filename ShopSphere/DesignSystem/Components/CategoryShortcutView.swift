import SwiftUI

// MARK: - Category Shortcut View

/// Reusable category shortcut populated from the product categories API.
struct CategoryShortcutView: View {

    let category: ProductCategoryDTO
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            VStack(spacing: 11) {
                Image(systemName: category.symbol)
                    .font(.system(size: 27, weight: .regular))
                    .foregroundStyle(AppTheme.Colors.buttonBGColor)
                    .frame(width: 72, height: 72)
                    .background(AppTheme.Colors.buttonBGColor.opacity(0.13))
                    .clipShape(RoundedRectangle(cornerRadius: 17))

                Text(category.displayName)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(AppTheme.Colors.primary)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
                    .minimumScaleFactor(0.8)
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }
}
