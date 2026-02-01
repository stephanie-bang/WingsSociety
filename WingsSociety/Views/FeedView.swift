import SwiftUI

struct FeedView: View {
    let posts = MockData.posts

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(posts, id: \.id) { post in
                        PostCardView(post: post)
                    }
                }
                .padding(.horizontal, 12)
            }
            .navigationTitle("Wings Society")
        }
    }
}

struct PostCardView: View {
    let post: Post

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Image placeholder
            RoundedRectangle(cornerRadius: 12)
                .fill(LinearGradient.brandContent)
                .frame(height: post.imageHeight)
                .overlay {
                    Image(systemName: post.imageURL)
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                }

            // Caption
            Text(post.caption)
                .font(BrandFonts.bodyMedium())
                .lineLimit(2)

            // Author & likes
            HStack {
                Image(systemName: "person.circle.fill")
                    .foregroundStyle(Color.brand.textSecondary)
                Text(post.authorName)
                    .font(BrandFonts.caption())
                    .foregroundStyle(Color.brand.textSecondary)
                Spacer()
                Image(systemName: "heart.fill")
                    .font(BrandFonts.caption())
                    .foregroundStyle(Color.brand.primary)
                Text("\(post.likes)")
                    .font(BrandFonts.caption())
                    .foregroundStyle(Color.brand.textSecondary)
            }
        }
        .padding(.bottom, 8)
    }
}

#Preview {
    FeedView()
}
