# Architecture

Feature modules follow VIPER:
- View: SwiftUI rendering and interactions.
- Presenter: presentation state and user-action handling, exposed with Combine.
- Interactor: feature use cases and business rules.
- Entity: feature models and API DTOs.
- Router/Builder: navigation decisions and dependency assembly.

App flow: ShopSphereApp → RootView → Splash → Login → MainTab.

Request/response networking uses async/await. Combine manages observable presentation state and will support reactive search, cart and wishlist updates. Views must not call APIs directly. Interactors depend on repository protocols; repositories use the shared network client.

Planned features: Home, Product Listing, Product Detail, Search, Camera Search, Wishlist, Cart, Checkout, Payment, Address, Order History, Account and Settings.
