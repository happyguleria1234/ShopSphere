import SwiftUI

// MARK: - Splash View

/// Displays the initial ShopSphere branding before opening the Login screen.
struct SplashView: View {

    @EnvironmentObject private var appState: AppState

    // MARK: View Body

    var body: some View {
        VStack(spacing: 12) {

            Image("splashLogo")
                .frame(width: 70,height: 70)
                .foregroundStyle(AppColors.white)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColors.backgroundSplash.ignoresSafeArea())

        // MARK: Splash Navigation

        .task {
            try? await Task.sleep(for: .seconds(1.5))
            appState.showLogin()
        }
    }
}
