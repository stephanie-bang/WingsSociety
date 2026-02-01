import Foundation

struct MockData {
    static let currentUser = User(
        username: "stylebysteph",
        displayName: "Stephanie",
        bio: "Fashion enthusiast. Curating looks & sharing inspiration.",
        profileImageURL: "person.circle.fill",
        followerCount: 1243,
        followingCount: 892
    )

    static let users: [User] = [
        currentUser,
        User(username: "urbanthread", displayName: "Maya Chen", bio: "Streetwear collector", profileImageURL: "person.circle.fill", followerCount: 5400, followingCount: 320),
        User(username: "vintagequeen", displayName: "Ava Brooks", bio: "Vintage finds & thrift flips", profileImageURL: "person.circle.fill", followerCount: 12000, followingCount: 540),
        User(username: "minimalmode", displayName: "Leo Park", bio: "Less is more", profileImageURL: "person.circle.fill", followerCount: 3200, followingCount: 180),
    ]

    static let posts: [Post] = [
        Post(imageURL: "tshirt.fill", caption: "Summer layering essentials", authorName: "Maya Chen", likes: 234, tags: ["summer", "layering", "casual"], imageHeight: 260),
        Post(imageURL: "bag.fill", caption: "Thrifted this vintage bag for $12!", authorName: "Ava Brooks", likes: 891, tags: ["vintage", "thrift", "bags"], imageHeight: 200),
        Post(imageURL: "shoe.fill", caption: "New kicks for the season", authorName: "Leo Park", likes: 156, tags: ["sneakers", "minimal", "footwear"], imageHeight: 240),
        Post(imageURL: "tshirt.fill", caption: "Monochrome mood", authorName: "Stephanie", likes: 432, tags: ["monochrome", "aesthetic"], imageHeight: 180),
        Post(imageURL: "bag.fill", caption: "Everyday carry rotation", authorName: "Maya Chen", likes: 678, tags: ["accessories", "daily"], imageHeight: 300),
        Post(imageURL: "shoe.fill", caption: "Platform boots appreciation post", authorName: "Ava Brooks", likes: 1023, tags: ["boots", "vintage", "fall"], imageHeight: 220),
        Post(imageURL: "tshirt.fill", caption: "Oversized blazer styling 3 ways", authorName: "Leo Park", likes: 345, tags: ["blazer", "styling", "tips"], imageHeight: 280),
        Post(imageURL: "bag.fill", caption: "Color pop accessories", authorName: "Stephanie", likes: 567, tags: ["color", "accessories", "spring"], imageHeight: 190),
    ]

    static let products: [Product] = [
        Product(title: "Vintage Levi's 501", price: 45.00, imageURL: "tag.fill", sellerName: "Ava Brooks", condition: "Good", size: "28", category: "Bottoms"),
        Product(title: "Oversized Wool Blazer", price: 68.00, imageURL: "tag.fill", sellerName: "Leo Park", condition: "Like New", size: "M", category: "Outerwear"),
        Product(title: "Platform Doc Martens", price: 120.00, imageURL: "tag.fill", sellerName: "Maya Chen", condition: "Good", size: "8", category: "Shoes"),
        Product(title: "Silk Slip Dress", price: 35.00, imageURL: "tag.fill", sellerName: "Stephanie", condition: "New", size: "S", category: "Dresses"),
        Product(title: "Cropped Denim Jacket", price: 52.00, imageURL: "tag.fill", sellerName: "Ava Brooks", condition: "Good", size: "M", category: "Outerwear"),
        Product(title: "Chunky Gold Necklace", price: 22.00, imageURL: "tag.fill", sellerName: "Maya Chen", condition: "New", size: "OS", category: "Accessories"),
    ]
}
