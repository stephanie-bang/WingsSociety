import SwiftUI
import SwiftData

@main
struct WingsSocietyApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            User.self,
            Post.self,
            Product.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    init() {
        #if canImport(UIKit)
        let appearance = UINavigationBarAppearance()
        appearance.configureWithDefaultBackground()

        let titleColor = UIColor(red: 0x3C/255, green: 0x3C/255, blue: 0x43/255, alpha: 1)

        if let headerFont = UIFont(name: "BacasimeAntique-Regular", size: 17) {
            appearance.titleTextAttributes = [
                .foregroundColor: titleColor,
                .font: headerFont
            ]
        }
        if let largeHeaderFont = UIFont(name: "BacasimeAntique-Regular", size: 34) {
            appearance.largeTitleTextAttributes = [
                .foregroundColor: titleColor,
                .font: largeHeaderFont
            ]
        }

        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        #endif
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
