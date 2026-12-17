import Foundation

// MARK: - Product API Response

/// Response returned by DummyJSON product collection endpoints.
struct ProductsResponseDTO: Decodable {
    let products: [ProductDTO]
    let total: Int
    let skip: Int
    let limit: Int
}

/// Product data provided by DummyJSON.
struct ProductDTO: Decodable, Identifiable {
    let id: Int
    let title: String
    let description: String
    let category: String
    let price: Double
    let discountPercentage: Double
    let rating: Double
    let stock: Int
    let brand: String?
    let thumbnail: String
    let images: [String]
    
    var displayPrice: String {
        price.formatted(.currency(code: Locale.current.currency?.identifier ?? "USD"))
    }

    var colorCountLabel: String {
        // DummyJSON does not provide product color variants.
        category.replacingOccurrences(of: "-", with: " ").capitalized
    }

    var imageURL: URL? {
        URL(string: thumbnail)
    }
}

// MARK: - Product Category

/// Category object returned by GET /products/categories.
struct ProductCategoryDTO: Decodable, Identifiable {
    let slug: String
    let name: String
    let url: String

    var id: String { slug }
    
    var displayName: String {
        name
    }

    var symbol: String {
        if slug.contains("shoe") { return "shoe" }
        if slug.contains("shirt") || slug == "tops" { return "tshirt" }
        if slug.contains("bag") || slug.contains("watch") || slug.contains("jewellery") {
            return "bag"
        }
        return "square.grid.2x2"
    }
}

// MARK: - Home Screen Data

struct HomeScreenData {
    let featuredProduct: ProductDTO?
    let products: [ProductDTO]
    let categories: [ProductCategoryDTO]
}
