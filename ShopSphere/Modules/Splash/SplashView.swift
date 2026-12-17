import SwiftUI

// MARK: - Splash View

/// Displays the initial ShopSphere branding before opening the Login screen.
struct SplashView: View {

    @EnvironmentObject private var appState: AppState

    // MARK: View Body

    var body: some View {
        VStack(spacing: 12) {

            Image(systemName: "bag.fill")
                .font(.system(size: 42, weight: .semibold))
                .foregroundStyle(AppColors.accent)

            Text("ShopSphere")
                .font(.system(size: 30, weight: .bold, design: .rounded))
                .foregroundStyle(AppColors.primary)

            Text("Everything you love, in one place.")
                .font(.subheadline)
                .foregroundStyle(AppColors.secondaryText)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColors.background.ignoresSafeArea())

        // MARK: Splash Navigation

        .task {
            try? await Task.sleep(for: .seconds(1.5))
            appState.showLogin()
        }
    }
}
