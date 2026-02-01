import SwiftUI

struct ProfileView: View {
    let user = MockData.currentUser
    let posts = MockData.posts.filter { $0.authorName == "Stephanie" }

    private let columns = [
        GridItem(.flexible(), spacing: 2),
        GridItem(.flexible(), spacing: 2),
        GridItem(.flexible(), spacing: 2)
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Profile header
                    VStack(spacing: 12) {
                        Image(systemName: user.profileImageURL)
                            .font(.system(size: 70))
                            .foregroundStyle(Color.brand.primary.opacity(0.6))

                        Text(user.displayName)
                            .font(BrandFonts.header())

                        Text("@\(user.username)")
                            .font(BrandFonts.body())
                            .foregroundStyle(Color.brand.textSecondary)

                        Text(user.bio)
                            .font(BrandFonts.body())
                            .foregroundStyle(Color.brand.textSecondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)

                        // Stats
                        HStack(spacing: 40) {
                            VStack {
                                Text("\(user.followerCount)")
                                    .font(BrandFonts.headerSmall())
                                Text("Followers")
                                    .font(BrandFonts.caption())
                                    .foregroundStyle(Color.brand.textSecondary)
                            }
                            VStack {
                                Text("\(user.followingCount)")
                                    .font(BrandFonts.headerSmall())
                                Text("Following")
                                    .font(BrandFonts.caption())
                                    .foregroundStyle(Color.brand.textSecondary)
                            }
                            VStack {
                                Text("\(posts.count)")
                                    .font(BrandFonts.headerSmall())
                                Text("Posts")
                                    .font(BrandFonts.caption())
                                    .foregroundStyle(Color.brand.textSecondary)
                            }
                        }
                        .padding(.top, 4)
                    }
                    .padding(.top, 8)

                    Divider()

                    // Posts grid
                    LazyVGrid(columns: columns, spacing: 2) {
                        ForEach(posts, id: \.id) { post in
                            RoundedRectangle(cornerRadius: 4)
                                .fill(LinearGradient.brandContent)
                                .aspectRatio(1, contentMode: .fill)
                                .overlay {
                                    Image(systemName: post.imageURL)
                                        .font(.title2)
                                        .foregroundStyle(.white)
                                }
                        }
                    }
                    .padding(.horizontal, 2)
                }
            }
            .navigationTitle("Profile")
        }
    }
}

#Preview {
    ProfileView()
}
