import SwiftUI

// MARK: - Product Card View

/// Reusable product card for horizontal product shelves and listing screens.
struct ProductCardView: View {

    // MARK: Properties

    let product: ProductDTO
    var isSaved = false
    var onWishlistTap: () -> Void = {}
    var onAddToCart: () -> Void = {}
    var onSelect: () -> Void = {}

    // MARK: View Body

    var body: some View {
        VStack(alignment: .leading, spacing: 9) {
            ZStack(alignment: .topTrailing) {
                AsyncImage(url: product.imageURL) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()
                            .padding(12)
                    case .failure:
                        imagePlaceholder
                    case .empty:
                        ProgressView()
                    @unknown default:
                        imagePlaceholder
                    }
                }
                .frame(height: 164)
                .frame(maxWidth: .infinity)
                .background(Color(red: 0.96, green: 0.96, blue: 0.95))
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .contentShape(Rectangle())
                .onTapGesture(perform: onSelect)

                Button(action: onWishlistTap) {
                    Image(systemName: isSaved ? "heart.fill" : "heart")
                        .font(.system(size: 21))
                        .foregroundStyle(isSaved ? .red : Color.gray.opacity(0.45))
                        .padding(11)
                }
                .accessibilityLabel(isSaved ? "Remove from wishlist" : "Add to wishlist")
            }

            AppText(
                title: product.title,
                style: AppTextStyle(
                    font: .system(size: 16, weight: .semibold),
                    color: AppTheme.Colors.primary,
                    weight: .semibold,
                    lineLimit: 1
                )
            )

            AppText(
                title: product.category.replacingOccurrences(of: "-", with: " ").capitalized,
                style: AppTextStyle(
                    font: .system(size: 12, weight: .medium),
                    color: AppTheme.Colors.secondaryText,
                    weight: .medium,
                    lineLimit: 1
                )
            )
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Color.gray.opacity(0.15))
            .clipShape(RoundedRectangle(cornerRadius: 6))

            HStack {
                AppText(
                    title: product.displayPrice,
                    style: AppTextStyle(
                        font: .system(size: 16, weight: .bold),
                        color: AppTheme.Colors.primary,
                        weight: .bold,
                        lineLimit: 1,
                        minimumScaleFactor: 0.8
                    )
                )

                Spacer(minLength: 4)

                Button(action: onAddToCart) {
                    Image(systemName: "plus")
                        .font(.system(size: 19, weight: .medium))
                        .foregroundStyle(AppTheme.Colors.primary)
                }
                .accessibilityLabel("Add \(product.title) to cart")
            }
            .padding(.top, 4)
        }
        .padding(12)
        .frame(width: 198)
        .background(AppTheme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 22))
    }

    // MARK: Placeholder

    private var imagePlaceholder: some View {
        Image(systemName: "photo")
            .font(.system(size: 30))
            .foregroundStyle(AppTheme.Colors.secondaryText)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
