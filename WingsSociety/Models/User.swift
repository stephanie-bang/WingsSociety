import Foundation
import SwiftData

@Model
final class User {
    @Attribute(.unique) var id: UUID
    var username: String
    var displayName: String
    var bio: String
    var profileImageURL: String
    var followerCount: Int
    var followingCount: Int

    init(
        id: UUID = UUID(),
        username: String,
        displayName: String,
        bio: String = "",
        profileImageURL: String = "",
        followerCount: Int = 0,
        followingCount: Int = 0
    ) {
        self.id = id
        self.username = username
        self.displayName = displayName
        self.bio = bio
        self.profileImageURL = profileImageURL
        self.followerCount = followerCount
        self.followingCount = followingCount
    }
}
