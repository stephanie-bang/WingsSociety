import Foundation
import SwiftData

@Model
final class Product {
    @Attribute(.unique) var id: UUID
    var title: String
    var price: Double
    var imageURL: String
    var sellerName: String
    var condition: String
    var size: String
    var category: String

    init(
        id: UUID = UUID(),
        title: String,
        price: Double,
        imageURL: String,
        sellerName: String,
        condition: String = "Good",
        size: String = "M",
        category: String = "Tops"
    ) {
        self.id = id
        self.title = title
        self.price = price
        self.imageURL = imageURL
        self.sellerName = sellerName
        self.condition = condition
        self.size = size
        self.category = category
    }
}
