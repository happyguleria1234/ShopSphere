import SwiftUI

// MARK: - Root View

/// Selects the root screen based on the current application route.
struct RootView: View {

    @EnvironmentObject private var appState: AppState

    // MARK: View Body

    var body: some View {
        Group {
            switch appState.route {
            case .splash:
                SplashView()

            case .login:
                LoginBuilder.build {
                    appState.showHome()
                }

            case .home:
                MainTabView()
            }
        }
        .preferredColorScheme(.light)
    }
}
