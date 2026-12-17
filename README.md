# ShopSphere

SwiftUI e-commerce learning app using VIPER, Combine and async/await.

## Foundation
- iOS 17+, Swift 5
- Splash → Login → Main Tab flow
- Login feature separated into View, Presenter, Interactor, Entity and Builder
- URLSession networking abstraction and DummyJSON demo authentication
- XcodeGen project configuration

## Run
1. Install XcodeGen: `brew install xcodegen`
2. Run `xcodegen generate` from the repository root.
3. Open `ShopSphere.xcodeproj` in Xcode and run on an iOS 17+ simulator.

Demo login credentials are documented at https://dummyjson.com/docs/auth. Do not use personal credentials.

See [ARCHITECTURE.md](ARCHITECTURE.md). UI will be implemented progressively against the selected Shopy Figma community file; Figma assets have not yet been imported.
