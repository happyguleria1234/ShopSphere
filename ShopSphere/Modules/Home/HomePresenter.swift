import Combine
import Foundation

// MARK: - Home Presenter

/// Owns Home screen state and coordinates product loading and filtering.
final class HomePresenter: ObservableObject {

    // MARK: Published State

    @Published private(set) var featuredProduct: ProductDTO?
    @Published private(set) var products: [ProductDTO] = []
    @Published private(set) var categories: [ProductCategoryDTO] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?
    @Published var searchText = ""

    // MARK: Private Properties

    private let interactor: HomeInteractorProtocol
    private var cancellables = Set<AnyCancellable>()
    private var allProducts: [ProductDTO] = []

    // MARK: Initialization

    init(interactor: HomeInteractorProtocol) {
        self.interactor = interactor
    }

    // MARK: Actions

    func loadHome() {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil

        interactor.fetchHomeData()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                guard let self else { return }
                self.isLoading = false
                if case .failure(let error) = completion {
                    self.errorMessage = error.localizedDescription
                }
            } receiveValue: { [weak self] data in
                self?.featuredProduct = data.featuredProduct
                self?.allProducts = data.products
                self?.products = data.products
                self?.categories = data.categories
            }
            .store(in: &cancellables)
    }

    func search() {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else {
            products = allProducts
            return
        }

        isLoading = true
        interactor.searchProducts(query: query)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                guard let self else { return }
                self.isLoading = false
                if case .failure(let error) = completion {
                    self.errorMessage = error.localizedDescription
                }
            } receiveValue: { [weak self] in
                self?.products = $0
            }
            .store(in: &cancellables)
    }

    func select(category: ProductCategoryDTO) {
        isLoading = true
        errorMessage = nil

        interactor.fetchProducts(category: category.slug)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                guard let self else { return }
                self.isLoading = false
                if case .failure(let error) = completion {
                    self.errorMessage = error.localizedDescription
                }
            } receiveValue: { [weak self] in
                self?.products = $0
            }
            .store(in: &cancellables)
    }

    func showAllProducts() {
        products = allProducts
    }
}

// MARK: - Home Builder

enum HomeBuilder {
    static func build() -> HomeView {
        let repository = HomeRepository()
        let presenter = HomePresenter(interactor: repository)
        return HomeView(presenter: presenter)
    }
}
