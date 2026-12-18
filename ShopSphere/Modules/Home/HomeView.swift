import SwiftUI

// MARK: - Home View

/// Displays the API-driven ShopSphere storefront.
struct HomeView: View {

    // MARK: State

    @StateObject private var presenter: HomePresenter
    @State private var savedProductIDs: Set<Int> = []

    // MARK: Initialization

    init(presenter: HomePresenter) {
        _presenter = StateObject(wrappedValue: presenter)
    }

    // MARK: View Body

    var body: some View {
        ZStack(alignment: .top) {
            AppTheme.Colors.background.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    headerSection
                    contentSection
                }
                .padding(.bottom, 10)
            }
            .ignoresSafeArea(edges: .top)
        }
        .toolbar(.hidden, for: .navigationBar)
        .onAppear(perform: presenter.loadHome)
    }

    // MARK: Header

    private var headerSection: some View {
        VStack {
            HStack(spacing: 14) {
                HStack(spacing: 10) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 21))
                        .foregroundStyle(Color.gray.opacity(0.55))

                    TextField("Search products", text: $presenter.searchText)
                        .font(.system(size: 16))
                        .foregroundStyle(AppTheme.Colors.primary)
                        .submitLabel(.search)
                        .onSubmit(presenter.search)
                }
                .padding(.horizontal, 16)
                .frame(height: 58)
                .background(AppTheme.Colors.surface)
                .clipShape(RoundedRectangle(cornerRadius: 18))

                Button(action: {}) {
                    Image(systemName: "camera")
                        .font(.system(size: 27, weight: .semibold))
                        .foregroundStyle(AppTheme.Colors.buttonBGColor)
                        .frame(width: 64, height: 58)
                        .background(AppTheme.Colors.surface)
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                }
                .accessibilityLabel("Search with camera")
            }
            .padding(.horizontal, 28)
            .padding(.top, 70)
            Spacer(minLength: 0)
        }
        .frame(height: 260)
        .frame(maxWidth: .infinity)
        .background(AppTheme.Colors.buttonBGColor)
        .clipShape(
            UnevenRoundedRectangle(bottomLeadingRadius: 54, bottomTrailingRadius: 54)
        )
    }

    // MARK: Home Content

    @ViewBuilder
    private var contentSection: some View {
        if presenter.isLoading && presenter.products.isEmpty {
            ProgressView(AppStrings.Loading.loadingData)
                .frame(maxWidth: .infinity, minHeight: 320)
                .padding(.top, -120)
        } else if let error = presenter.errorMessage, presenter.products.isEmpty {
            errorView(error)
                .padding(.top, -120)
        } else {
            VStack(spacing: 0) {
                if let featuredProduct = presenter.featuredProduct {
                    FeaturedProductCard(product: featuredProduct)
                        .padding(.top, -120)
                }

                if !presenter.categories.isEmpty {
                    categorySection
                        .padding(.top, 30)
                }

                productsSection
                    .padding(.top, 20)
            }
        }
    }

    // MARK: Categories

    /// Displays category shortcuts in a horizontally scrolling row.
    private var categorySection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: 12) {
                ForEach(presenter.categories) { category in
                    CategoryShortcutView(category: category) {
                        presenter.select(category: category)
                    }
                    .frame(width: 84)
                }
            }
            .padding(.horizontal, 20)
        }
    }

    // MARK: Products

    private var productsSection: some View {
        VStack(alignment: .leading, spacing: 22) {
            HStack {
                AppText(
                    title: "New Products",
                    style: AppTextStyle(
                        font: .system(size: 23, weight: .bold),
                        color: AppTheme.Colors.primary,
                        weight: .bold
                    )
                )

                Spacer()

                Button(action: presenter.showAllProducts) {
                    AppText(
                        title: "View all",
                        style: AppTextStyle(
                            font: .system(size: 15, weight: .semibold),
                            color: .white,
                            weight: .semibold,
                            alignment: .center
                        )
                    )
                    .padding(.horizontal, 17)
                    .frame(height: 50)
                    .background(AppTheme.Colors.buttonBGColor)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            .padding(.horizontal, 28)

            if presenter.isLoading {
                ProgressView()
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 24)
            }

            if let error = presenter.errorMessage {
                AppText(
                    title: error,
                    style: AppTextStyle(
                        font: .footnote,
                        color: AppTheme.Colors.error
                    )
                )
                .padding(.horizontal, 28)
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 14) {
                    ForEach(presenter.products) { product in
                        ProductCardView(
                            product: product,
                            isSaved: savedProductIDs.contains(product.id),
                            onWishlistTap: { toggleSaved(product.id) }
                        )
                    }
                }
                .padding(.horizontal, 28)
            }
        }
        .padding(.top, 26)
        .padding(.bottom, 30)
        .background(Color(red: 0.96, green: 0.97, blue: 0.98))
        .clipShape(RoundedRectangle(cornerRadius: 32))
    }

    // MARK: Error State

    private func errorView(_ message: String) -> some View {
        VStack(spacing: 12) {
            Image(systemName: "wifi.exclamationmark")
                .font(.system(size: 30))
                .foregroundStyle(AppTheme.Colors.secondaryText)
            AppText(
                title: message,
                style: AppTextStyle(
                    font: .body,
                    color: AppTheme.Colors.secondaryText,
                    alignment: .center,
                    fixedSizeVertical: true
                )
            )
            AppButton(title: AppStrings.Common.retry, action: presenter.loadHome)
                .padding(.horizontal, 40)
        }
        .frame(maxWidth: .infinity, minHeight: 260)
    }

    // MARK: Wishlist State

    private func toggleSaved(_ productID: Int) {
        if savedProductIDs.contains(productID) {
            savedProductIDs.remove(productID)
        } else {
            savedProductIDs.insert(productID)
        }
    }
}

// MARK: - Featured Product Card

/// Reusable featured-product banner driven by the API product payload.
private struct FeaturedProductCard: View {

    let product: ProductDTO

    var body: some View {
        HStack(spacing: 18) {
            AsyncImage(url: product.imageURL) { phase in
                switch phase {
                case .success(let image):
                    image.resizable().scaledToFit().padding(8)
                case .failure:
                    Image(systemName: "photo")
                        .foregroundStyle(AppTheme.Colors.secondaryText)
                case .empty:
                    ProgressView()
                @unknown default:
                    EmptyView()
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 132)
            .background(Color(red: 0.96, green: 0.96, blue: 0.95))
            .clipShape(RoundedRectangle(cornerRadius: 17))

            VStack(alignment: .leading, spacing: 7) {
                AppText(
                    title: "Popular",
                    style: AppTextStyle(
                        font: .system(size: 16, weight: .medium),
                        color: AppTheme.Colors.primary,
                        weight: .medium
                    )
                )

                AppText(
                    title: product.title,
                    style: AppTextStyle(
                        font: .system(size: 18, weight: .bold),
                        color: AppTheme.Colors.primary,
                        weight: .bold,
                        lineLimit: 2
                    )
                )

                AppText(
                    title: product.displayPrice,
                    style: AppTextStyle(
                        font: .system(size: 15, weight: .semibold),
                        color: AppTheme.Colors.secondaryText,
                        weight: .semibold
                    )
                )

                AppText(
                    title: "Buy now",
                    style: AppTextStyle(
                        font: .system(size: 15, weight: .semibold),
                        color: .white,
                        weight: .semibold,
                        alignment: .center
                    )
                )
                .padding(.horizontal, 16)
                .frame(height: 42)
                .background(AppTheme.Colors.primary)
                .clipShape(RoundedRectangle(cornerRadius: 11))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(18)
        .background(AppTheme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 28))
        .shadow(color: .black.opacity(0.06), radius: 18, x: 0, y: 8)
        .padding(.horizontal, 28)
    }
}
