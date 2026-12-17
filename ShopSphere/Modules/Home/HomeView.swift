import SwiftUI

// MARK: - Home View

/// Displays the ShopSphere storefront and its featured shopping sections.
struct HomeView: View {

    // MARK: State

    @State private var searchText = ""
    @State private var selectedCategory = "Men"
    @State private var savedProducts: Set<Int> = []

    // MARK: Sample Content

    private let categories = [
        HomeCategory(title: "Men", symbol: "tshirt"),
        HomeCategory(title: "Women", symbol: "figure.dress.line.vertical.figure"),
        HomeCategory(title: "Kids", symbol: "figure.and.child.holdinghands"),
        HomeCategory(title: "Sale", symbol: "tag")
    ]

    private let products = [
        HomeProduct(id: 1, name: "Nike React Miler", price: "$170.00", colors: "5 Colors"),
        HomeProduct(id: 2, name: "Nike Air Max 270", price: "$112.00", colors: "5 Colors"),
        HomeProduct(id: 3, name: "Nike Air Zoom", price: "$120.00", colors: "4 Colors")
    ]

    // MARK: View Body

    var body: some View {
        ZStack(alignment: .top) {
            AppTheme.Colors.background.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    headerSection
                    featuredSection
                        .padding(.top, -132)
                    categorySection
                        .padding(.top, 30)
                    newProductsSection
                        .padding(.top, 38)
                }
                .padding(.bottom, 24)
            }
            .ignoresSafeArea(edges: .top)
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    // MARK: Header

    private var headerSection: some View {
        VStack(spacing: 0) {
            HStack(spacing: 14) {
                HStack(spacing: 10) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 21, weight: .regular))
                        .foregroundStyle(Color.gray.opacity(0.55))

                    TextField("Search", text: $searchText)
                        .font(.system(size: 16))
                        .foregroundStyle(AppTheme.Colors.primary)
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
            .padding(.top, 104)

            Spacer(minLength: 0)
        }
        .frame(height: 382)
        .frame(maxWidth: .infinity)
        .background(AppTheme.Colors.buttonBGColor)
        .clipShape(
            UnevenRoundedRectangle(
                bottomLeadingRadius: 54,
                bottomTrailingRadius: 54
            )
        )
    }

    // MARK: Featured Product

    private var featuredSection: some View {
        VStack(spacing: 20) {
            HStack(spacing: 18) {
                ZStack {
                    RoundedRectangle(cornerRadius: 17)
                        .fill(Color(red: 0.96, green: 0.96, blue: 0.95))

                    Image(systemName: "shoe")
                        .font(.system(size: 72, weight: .light))
                        .foregroundStyle(AppTheme.Colors.buttonBGColor.opacity(0.75))
                }
                .frame(height: 132)

                VStack(alignment: .leading, spacing: 7) {
                    Text("Popular")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundStyle(AppTheme.Colors.primary)

                    Text("Air Max 2090")
                        .font(.system(size: 19, weight: .bold))
                        .foregroundStyle(AppTheme.Colors.primary)
                        .fixedSize(horizontal: false, vertical: true)

                    Button(action: {}) {
                        Text("Buy now")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 17)
                            .frame(height: 48)
                            .background(AppTheme.Colors.primary)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }

            HStack(spacing: 6) {
                Circle().fill(AppTheme.Colors.primary).frame(width: 7, height: 7)
                Circle().fill(Color.gray.opacity(0.45)).frame(width: 7, height: 7)
                Circle().fill(Color.gray.opacity(0.45)).frame(width: 7, height: 7)
            }
        }
        .padding(18)
        .background(AppTheme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 28))
        .shadow(color: .black.opacity(0.06), radius: 18, x: 0, y: 8)
        .padding(.horizontal, 28)
    }

    // MARK: Categories

    private var categorySection: some View {
        HStack(spacing: 0) {
            ForEach(categories) { category in
                Button {
                    selectedCategory = category.title
                } label: {
                    VStack(spacing: 11) {
                        Image(systemName: category.symbol)
                            .font(.system(size: 28, weight: .regular))
                            .foregroundStyle(AppTheme.Colors.buttonBGColor)
                            .frame(width: 72, height: 72)
                            .background(AppTheme.Colors.buttonBGColor.opacity(0.13))
                            .clipShape(RoundedRectangle(cornerRadius: 17))

                        Text(category.title)
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(AppTheme.Colors.primary)
                    }
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 20)
    }

    // MARK: New Products

    private var newProductsSection: some View {
        VStack(alignment: .leading, spacing: 22) {
            HStack {
                Text("New Products")
                    .font(.system(size: 23, weight: .bold))
                    .foregroundStyle(AppTheme.Colors.primary)

                Spacer()

                Button(action: {}) {
                    Text("View all")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 17)
                        .frame(height: 50)
                        .background(AppTheme.Colors.buttonBGColor)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            .padding(.horizontal, 28)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 14) {
                    ForEach(products) { product in
                        productCard(product)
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

    // MARK: Product Card

    private func productCard(_ product: HomeProduct) -> some View {
        VStack(alignment: .leading, spacing: 9) {
            ZStack(alignment: .topTrailing) {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(red: 0.96, green: 0.96, blue: 0.95))

                Image(systemName: "shoe")
                    .font(.system(size: 65, weight: .light))
                    .foregroundStyle(AppTheme.Colors.primary.opacity(0.65))

                Button {
                    if savedProducts.contains(product.id) {
                        savedProducts.remove(product.id)
                    } else {
                        savedProducts.insert(product.id)
                    }
                } label: {
                    Image(systemName: savedProducts.contains(product.id) ? "heart.fill" : "heart")
                        .font(.system(size: 21))
                        .foregroundStyle(savedProducts.contains(product.id) ? .red : Color.gray.opacity(0.35))
                        .padding(11)
                }
            }
            .frame(height: 164)

            Text(product.name)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(AppTheme.Colors.primary)
                .lineLimit(1)

            Text(product.colors)
                .font(.system(size: 12, weight: .medium))
                .foregroundStyle(AppTheme.Colors.secondaryText)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(Color.gray.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 6))

            HStack {
                Text(product.price)
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(AppTheme.Colors.primary)

                Spacer(minLength: 8)

                Button(action: {}) {
                    Image(systemName: "plus")
                        .font(.system(size: 19, weight: .medium))
                        .foregroundStyle(AppTheme.Colors.primary)
                }
                .accessibilityLabel("Add \(product.name) to cart")
            }
            .padding(.top, 4)
        }
        .padding(12)
        .frame(width: 198)
        .background(AppTheme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 22))
    }
}

// MARK: - Home Models

private struct HomeCategory: Identifiable {
    let title: String
    let symbol: String

    var id: String { title }
}

private struct HomeProduct: Identifiable {
    let id: Int
    let name: String
    let price: String
    let colors: String
}
