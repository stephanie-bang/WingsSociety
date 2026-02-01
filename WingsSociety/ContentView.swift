import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            FeedView()
                .tabItem {
                    Label("Feed", systemImage: "square.grid.2x2.fill")
                }

            CreateView()
                .tabItem {
                    Label("Create", systemImage: "plus.square.fill")
                }

            MarketplaceView()
                .tabItem {
                    Label("Shop", systemImage: "bag.fill")
                }

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
        }
        .tint(Color.brand.primary)
    }
}

#Preview {
    ContentView()
}
