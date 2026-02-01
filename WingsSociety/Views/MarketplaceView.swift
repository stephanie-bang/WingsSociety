import SwiftUI

struct MarketplaceView: View {
    let products = MockData.products

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(products, id: \.id) { product in
                        ProductCardView(product: product)
                    }
                }
                .padding(.horizontal, 12)
            }
            .navigationTitle("Marketplace")
        }
    }
}

struct ProductCardView: View {
    let product: Product

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Image placeholder
            RoundedRectangle(cornerRadius: 12)
                .fill(LinearGradient.brandShop)
                .frame(height: 180)
                .overlay {
                    Image(systemName: product.imageURL)
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                }

            Text(product.title)
                .font(BrandFonts.bodyMedium())
                .lineLimit(1)

            Text("$\(product.price, specifier: "%.0f")")
                .font(BrandFonts.price())
                .foregroundStyle(Color.brand.primary)

            HStack {
                Text(product.size)
                    .font(BrandFonts.caption())
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(Color.brand.textSecondary.opacity(0.15))
                    .clipShape(Capsule())

                Text(product.condition)
                    .font(BrandFonts.caption())
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(Color.brand.primary.opacity(0.1))
                    .foregroundStyle(Color.brand.primary)
                    .clipShape(Capsule())
            }
        }
        .padding(.bottom, 8)
    }
}

#Preview {
    MarketplaceView()
}
