import Foundation
import SwiftData

@Model
final class Post {
    @Attribute(.unique) var id: UUID
    var imageURL: String
    var caption: String
    var authorName: String
    var likes: Int
    var tags: [String]
    var createdAt: Date
    var imageHeight: Double

    init(
        id: UUID = UUID(),
        imageURL: String,
        caption: String,
        authorName: String,
        likes: Int = 0,
        tags: [String] = [],
        createdAt: Date = Date(),
        imageHeight: Double = 200
    ) {
        self.id = id
        self.imageURL = imageURL
        self.caption = caption
        self.authorName = authorName
        self.likes = likes
        self.tags = tags
        self.createdAt = createdAt
        self.imageHeight = imageHeight
    }
}
