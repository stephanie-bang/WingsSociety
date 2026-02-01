import SwiftUI

struct CreateView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer()

                Image(systemName: "plus.rectangle.on.folder.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(Color.brand.primary.opacity(0.6))

                Text("Creative Studio")
                    .font(BrandFonts.header())

                Text("Create collages, moodboards, and style your looks")
                    .font(BrandFonts.body())
                    .foregroundStyle(Color.brand.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)

                Button {
                    // TODO: open creative workspace
                } label: {
                    Label("New Project", systemImage: "plus")
                        .font(BrandFonts.headerSmall())
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.brand.primary.opacity(0.1))
                        .foregroundStyle(Color.brand.primary)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(.horizontal, 40)

                Spacer()
            }
            .navigationTitle("Create")
        }
    }
}

#Preview {
    CreateView()
}
