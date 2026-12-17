import SwiftUI
struct MainTabView: View {
    var body: some View {
        TabView {
            NavigationStack {
                VStack(spacing: 12) {
                    Image(systemName: "bag").font(.system(size: 36)).foregroundStyle(AppColors.accent)
                    Text("Home").font(.title2.bold())
                    Text("Your ShopSphere home screen starts here.").foregroundStyle(AppColors.secondaryText)
                }.frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(AppColors.background).navigationTitle("ShopSphere")
            }.tabItem { Label("Home", systemImage: "house") }
            NavigationStack { Text("Wishlist").navigationTitle("Wishlist") }
                .tabItem { Label("Wishlist", systemImage: "heart") }
            NavigationStack { Text("Cart").navigationTitle("Cart") }
                .tabItem { Label("Cart", systemImage: "cart") }
            NavigationStack { Text("Account").navigationTitle("Account") }
                .tabItem { Label("Account", systemImage: "person") }
        }.tint(AppColors.accent)
    }
}
