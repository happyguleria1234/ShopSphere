import SwiftUI

// MARK: - Splash View

/// Displays ShopSphere branding while the app restores an existing session.
struct SplashView: View {

    @EnvironmentObject private var appState: AppState

    // MARK: View Body

    var body: some View {
        VStack(spacing: 12) {
            Image("splashLogo")
                .frame(width: 70, height: 70)
                .foregroundStyle(AppColors.white)

            ProgressView()
                .tint(AppColors.white)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColors.backgroundSplash.ignoresSafeArea())
        .task {
            // Keep the splash visible briefly while checking the saved session.
            try? await Task.sleep(for: .seconds(1))
            appState.restoreSession()
        }
    }
}
