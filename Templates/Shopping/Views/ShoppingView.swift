import SwiftUI

struct ShoppingView: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    @StateObject private var viewModel = ShoppingViewModel()

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var typography: ThemeTypography { theme.typography }
    private var layout: ThemeLayout { theme.layout }

    let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Search bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(colors.textMuted)
                    TextField("Search products…", text: $viewModel.state.searchQuery)
                        .font(typography.bodyFont)
                        .foregroundColor(colors.textPrimary)
                    if !viewModel.state.searchQuery.isEmpty {
                        Button { viewModel.state.searchQuery = "" } label: {
                            Image(systemName: "xmark.circle.fill").foregroundColor(colors.textMuted)
                        }
                    }
                }
                .padding(12)
                .background(colors.surface)
                .cornerRadius(layout.cornerRadiusMD)
                .overlay(RoundedRectangle(cornerRadius: layout.cornerRadiusMD).stroke(colors.border, lineWidth: 1))
                .padding(.horizontal, layout.spacingMD)
                .padding(.vertical, layout.spacingSM)

                // Category filters
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: layout.spacingSM) {
                        ForEach(viewModel.categories, id: \.self) { category in
                            ChipView(
                                category,
                                isSelected: viewModel.state.selectedCategory == category
                            ) {
                                viewModel.state.selectedCategory = category
                            }
                        }
                    }
                    .padding(.horizontal, layout.spacingMD)
                }
                .padding(.bottom, layout.spacingSM)

                // Toolbar row
                HStack {
                    Text("\(viewModel.filteredProducts.count) items")
                        .font(typography.captionFont)
                        .foregroundColor(colors.textMuted)
                    Spacer()
                    Button {
                        viewModel.state.displayMode = viewModel.state.displayMode == .grid ? .list : .grid
                    } label: {
                        Image(systemName: viewModel.state.displayMode == .grid ? "list.bullet" : "square.grid.2x2")
                            .foregroundColor(colors.primary)
                    }
                }
                .padding(.horizontal, layout.spacingMD)
                .padding(.bottom, layout.spacingSM)

                if viewModel.isLoading {
                    LoadingView(message: "Loading products…")
                } else if viewModel.filteredProducts.isEmpty {
                    EmptyStateView(
                        systemImage: "bag.badge.questionmark",
                        title: "No Products Found",
                        description: "Try adjusting your search or category filter.",
                        actionTitle: "Clear Filters"
                    ) {
                        viewModel.state.searchQuery = ""
                        viewModel.state.selectedCategory = "All"
                    }
                } else {
                    ScrollView {
                        if viewModel.state.displayMode == .grid {
                            LazyVGrid(columns: columns, spacing: layout.spacingMD) {
                                ForEach(viewModel.filteredProducts) { product in
                                    ProductGridCell(product: product) {
                                        viewModel.addToCart(product)
                                    }
                                }
                            }
                            .padding(layout.spacingMD)
                        } else {
                            LazyVStack(spacing: layout.spacingSM) {
                                ForEach(viewModel.filteredProducts) { product in
                                    ProductListCell(product: product) {
                                        viewModel.addToCart(product)
                                    }
                                }
                            }
                            .padding(layout.spacingMD)
                        }
                    }
                    .refreshable { await viewModel.refresh() }
                }
            }
            .background(colors.background.ignoresSafeArea())
            .navigationTitle("Shop")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack {
                        Image(systemName: "cart.fill")
                        if viewModel.state.totalCartQuantity > 0 {
                            Text("\(viewModel.state.totalCartQuantity)")
                                .font(.caption2.bold())
                        }
                    }
                    .foregroundColor(colors.primary)
                }
            }
        }
        .task { await viewModel.load() }
    }
}

private struct ProductGridCell: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    let product: ProductItem
    let onAddToCart: () -> Void

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }

    var body: some View {
        ThemedCard {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: product.systemImage)
                    .font(.system(size: 36))
                    .foregroundColor(colors.primary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 80)
                    .background(colors.primary.opacity(0.08))
                    .cornerRadius(theme.layout.cornerRadiusSM)

                Text(product.name)
                    .font(theme.typography.labelFont)
                    .foregroundColor(colors.textPrimary)
                    .lineLimit(2)

                Text("$\(product.price, specifier: "%.2f")")
                    .font(theme.typography.bodyFont)
                    .foregroundColor(colors.primary)

                Button(action: onAddToCart) {
                    Text("Add to Cart")
                        .font(theme.typography.captionFont)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                        .background(colors.primary)
                        .foregroundColor(.white)
                        .cornerRadius(theme.components.buttonStyle.cornerRadius)
                }
                .buttonStyle(.plain)
            }
        }
    }
}

private struct ProductListCell: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    let product: ProductItem
    let onAddToCart: () -> Void

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }

    var body: some View {
        ThemedCard {
            HStack(spacing: 12) {
                Image(systemName: product.systemImage)
                    .font(.system(size: 28))
                    .foregroundColor(colors.primary)
                    .frame(width: 56, height: 56)
                    .background(colors.primary.opacity(0.08))
                    .cornerRadius(theme.layout.cornerRadiusSM)

                VStack(alignment: .leading, spacing: 4) {
                    Text(product.name)
                        .font(theme.typography.bodyFont)
                        .foregroundColor(colors.textPrimary)
                    Text(product.description)
                        .font(theme.typography.captionFont)
                        .foregroundColor(colors.textSecondary)
                        .lineLimit(1)
                    Text("$\(product.price, specifier: "%.2f")")
                        .font(theme.typography.labelFont)
                        .foregroundColor(colors.primary)
                }
                Spacer()
                Button(action: onAddToCart) {
                    Image(systemName: "cart.badge.plus")
                        .foregroundColor(colors.primary)
                }
                .buttonStyle(.plain)
            }
        }
    }
}
