import Combine
import Foundation

// MARK: - Home Interactor Protocol

protocol HomeInteractorProtocol {
    func fetchHomeData() -> AnyPublisher<HomeScreenData, NetworkError>
    func searchProducts(query: String) -> AnyPublisher<[ProductDTO], NetworkError>
    func fetchProducts(category: String) -> AnyPublisher<[ProductDTO], NetworkError>
}

// MARK: - Home Repository

/// Handles product and category requests from DummyJSON.
final class HomeRepository: HomeInteractorProtocol {

    private let networkClient: NetworkClientProtocol
    private let baseURL = "https://dummyjson.com"

    init(networkClient: NetworkClientProtocol = NetworkClient()) {
        self.networkClient = networkClient
    }

    func fetchHomeData() -> AnyPublisher<HomeScreenData, NetworkError> {
        let productsPublisher = requestProducts(
            path: "/products",
            queryItems: [
                URLQueryItem(name: "limit", value: "12"),
                URLQueryItem(name: "sortBy", value: "id"),
                URLQueryItem(name: "order", value: "desc")
            ]
        )

        let categoriesPublisher = requestCategories()

        return Publishers.Zip(productsPublisher, categoriesPublisher)
            .map { products, categories in
                HomeScreenData(
                    featuredProduct: products.first,
                    products: products,
                    categories: Self.storefrontCategories(from: categories)
                )
            }
            .mapError(NetworkError.map)
            .eraseToAnyPublisher()
    }

    func searchProducts(query: String) -> AnyPublisher<[ProductDTO], NetworkError> {
        requestProducts(
            path: "/products/search",
            queryItems: [URLQueryItem(name: "q", value: query)]
        )
    }

    func fetchProducts(category: String) -> AnyPublisher<[ProductDTO], NetworkError> {
        requestProducts(path: "/products/category/\(category)", queryItems: [])
    }

    // MARK: Private Requests

    private func requestProducts(
        path: String,
        queryItems: [URLQueryItem]
    ) -> AnyPublisher<[ProductDTO], NetworkError> {
        guard var components = URLComponents(string: baseURL + path) else {
            return Fail(error: .invalidResponse).eraseToAnyPublisher()
        }
        components.queryItems = queryItems.isEmpty ? nil : queryItems

        guard let url = components.url else {
            return Fail(error: .invalidResponse).eraseToAnyPublisher()
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"

        return networkClient.request(request, responseType: ProductsResponseDTO.self)
            .map(\.products)
            .eraseToAnyPublisher()
    }

    private func requestCategories() -> AnyPublisher<[ProductCategoryDTO], NetworkError> {
        guard let url = URL(string: baseURL + "/products/categories") else {
            return Fail(error: .invalidResponse).eraseToAnyPublisher()
        }

        return networkClient.request(
            URLRequest(url: url),
            responseType: [ProductCategoryDTO].self
        )
    }

    /// Keeps the storefront shortcuts relevant to the clothing and accessories UI.
    private static func storefrontCategories(
        from categories: [ProductCategoryDTO]
    ) -> [ProductCategoryDTO] {
        let fashionCategories = categories.filter {
            let slug = $0.slug
            return slug.contains("mens-")
                || slug.contains("womens-")
                || slug == "tops"
        }
        return Array(fashionCategories.prefix(4))
    }
}
