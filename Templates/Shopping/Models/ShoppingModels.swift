import Foundation

enum SortOption: String, CaseIterable, Identifiable {
    case relevance = "Relevance"
    case priceLow = "Price: Low to High"
    case priceHigh = "Price: High to Low"
    case rating = "Top Rated"

    var id: String { rawValue }
}

enum DisplayMode {
    case grid, list
}

struct CartItem: Identifiable {
    let id = UUID()
    var product: ProductItem
    var quantity: Int
}

struct ShoppingState {
    var searchQuery: String = ""
    var selectedCategory: String = "All"
    var sortOption: SortOption = .relevance
    var displayMode: DisplayMode = .grid
    var cartItems: [CartItem] = []

    var totalCartPrice: Double {
        cartItems.reduce(0) { $0 + ($1.product.price * Double($1.quantity)) }
    }

    var totalCartQuantity: Int {
        cartItems.reduce(0) { $0 + $1.quantity }
    }

    mutating func addToCart(_ product: ProductItem) {
        if let index = cartItems.firstIndex(where: { $0.product.id == product.id }) {
            cartItems[index].quantity += 1
        } else {
            cartItems.append(CartItem(product: product, quantity: 1))
        }
    }

    mutating func removeFromCart(_ product: ProductItem) {
        cartItems.removeAll { $0.product.id == product.id }
    }
}
