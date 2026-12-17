import SwiftUI

// MARK: - ShopSphere App

/// The main entry point of the ShopSphere iOS application.
@main
struct ShopSphereApp: App {

    // MARK: App State

    @StateObject private var appState = AppState()

    // MARK: Scene

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appState)
        }
    }
}
