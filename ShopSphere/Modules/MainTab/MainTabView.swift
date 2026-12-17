import SwiftUI

// MARK: - Main Tab View

/// Provides the primary tab navigation for the shopping experience.
struct MainTabView: View {

    // MARK: View Body

    var body: some View {
        TabView {

            // MARK: Home Tab

            NavigationStack {
                HomeBuilder.build()
            }
            .tabItem {
                Label("Home", systemImage: "house")
            }

            // MARK: Wishlist Tab

            NavigationStack {
                Text("Wishlist")
                    .navigationTitle("Wishlist")
            }
            .tabItem {
                Label("Wishlist", systemImage: "heart")
            }

            // MARK: Cart Tab

            NavigationStack {
                Text("Cart")
                    .navigationTitle("Cart")
            }
            .tabItem {
                Label("Cart", systemImage: "cart")
            }

            // MARK: Account Tab

            NavigationStack {
                Text("Account")
                    .navigationTitle("Account")
            }
            .tabItem {
                Label("Account", systemImage: "person")
            }
        }
        .tint(AppTheme.Colors.buttonBGColor)
    }
}
