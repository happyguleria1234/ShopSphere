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
                    .frame(width: 84, height: 90)
                    .background(AppTheme.Colors.buttonBGColor.opacity(0.13))
                    .clipShape(RoundedRectangle(cornerRadius: 20))

                AppText(
                    title: category.displayName,
                    style: AppTextStyle(
                        font: .system(size: 12, weight: .medium),
                        color: AppTheme.Colors.primary,
                        weight: .medium,
                        alignment: .center,
                        lineLimit: 2,
                        fixedSizeVertical: true
                    )
                )
                .frame(width: 84, height: 32)
            }
        }
        .buttonStyle(.plain)
    }
}
