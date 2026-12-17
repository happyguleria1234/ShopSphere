import SwiftUI
struct RootView: View {
    @EnvironmentObject private var appState: AppState
    var body: some View {
        Group {
            switch appState.route {
            case .splash: SplashView()
            case .login: LoginBuilder.build { appState.showHome() }
            case .home: MainTabView()
            }
        }.preferredColorScheme(.light)
    }
}
