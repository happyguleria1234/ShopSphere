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
                AppText(
                    title: "Wishlist",
                    style: AppTextStyle(
                        font: .title2,
                        color: AppTheme.Colors.primary,
                        weight: .semibold
                    )
                )
                .navigationTitle("Wishlist")
            }
            .tabItem {
                Label("Wishlist", systemImage: "heart")
            }

            // MARK: Cart Tab

            NavigationStack {
                AppText(
                    title: "Cart",
                    style: AppTextStyle(
                        font: .title2,
                        color: AppTheme.Colors.primary,
                        weight: .semibold
                    )
                )
                .navigationTitle("Cart")
            }
            .tabItem {
                Label("Cart", systemImage: "cart")
            }

            // MARK: Account Tab

            NavigationStack {
                AppText(
                    title: "Account",
                    style: AppTextStyle(
                        font: .title2,
                        color: AppTheme.Colors.primary,
                        weight: .semibold
                    )
                )
                .navigationTitle("Account")
            }
            .tabItem {
                Label("Account", systemImage: "person")
            }
        }
        .tint(AppTheme.Colors.buttonBGColor)
    }
}
