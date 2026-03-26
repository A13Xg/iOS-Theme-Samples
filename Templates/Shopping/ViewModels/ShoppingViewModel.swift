import SwiftUI
import Combine

@MainActor
final class ShoppingViewModel: ObservableObject {
    @Published var state = ShoppingState()
    @Published var products: [ProductItem] = []
    @Published var isLoading: Bool = false
    @Published var isRefreshing: Bool = false

    private var allProducts: [ProductItem] = ProductItem.sampleProducts

    var filteredProducts: [ProductItem] {
        var result = allProducts

        if state.selectedCategory != "All" {
            result = result.filter { $0.category == state.selectedCategory }
        }

        if !state.searchQuery.isEmpty {
            result = result.filter {
                $0.name.localizedCaseInsensitiveContains(state.searchQuery) ||
                $0.description.localizedCaseInsensitiveContains(state.searchQuery) ||
                $0.category.localizedCaseInsensitiveContains(state.searchQuery)
            }
        }

        switch state.sortOption {
        case .priceLow: result.sort { $0.price < $1.price }
        case .priceHigh: result.sort { $0.price > $1.price }
        case .rating: result.sort { $0.rating > $1.rating }
        case .relevance: break
        }

        return result
    }

    var categories: [String] { ProductItem.categories }

    func load() async {
        isLoading = true
        try? await Task.sleep(nanoseconds: 800_000_000)
        products = allProducts
        isLoading = false
    }

    func refresh() async {
        isRefreshing = true
        try? await Task.sleep(nanoseconds: 600_000_000)
        allProducts = ProductItem.sampleProducts.shuffled()
        isRefreshing = false
    }

    func toggleFavorite(_ product: ProductItem) {
        if let index = allProducts.firstIndex(where: { $0.id == product.id }) {
            allProducts[index].isFavorited.toggle()
        }
    }

    func addToCart(_ product: ProductItem) {
        state.addToCart(product)
    }
}
