import Combine
import Foundation
@MainActor final class AppState: ObservableObject {
    enum Route { case splash, login, home }
    @Published var route: Route = .splash
    func showLogin() { route = .login }
    func showHome() { route = .home }
}
