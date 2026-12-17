import SwiftUI

// MARK: - App Theme

/// Single source of truth for ShopSphere's semantic colors.
/// Update the values here to restyle every component that uses the theme.
enum AppTheme {

    // MARK: Color Palette

    enum Colors {
        static let primary = Color(red: 0.20, green: 0.25, blue: 0.31)
        static let accent = Color(red: 0.91, green: 0.38, blue: 0.30)
        static let background = Color(red: 0.98, green: 0.98, blue: 0.97)
        static let backgroundSplash = Color(red: 0.067, green: 0.322, blue: 0.992)
        static let buttonBGColor = Color(red: 0.067, green: 0.322, blue: 0.992)
        static let surface = Color.white
        static let secondaryText = Color(red: 0.48, green: 0.49, blue: 0.51)
        static let border = secondaryText.opacity(0.25)
        static let success = Color.green
        static let error = Color.red
    }

    // MARK: Shape

    enum Shape {
        static let cornerRadius: CGFloat = 12
        static let buttonCornerRadius: CGFloat = 12
    }

    // MARK: Spacing

    enum Spacing {
        static let screenPadding: CGFloat = 24
        static let fieldVerticalPadding: CGFloat = 16
        static let fieldHorizontalPadding: CGFloat = 16
    }

    // MARK: Typography

    enum Typography {
        static let button = Font.body.weight(.semibold)
        static let input = Font.body.weight(.medium)
    }
}

// MARK: - App Background

/// Applies the global themed background to a screen or container.
struct AppBackground<Content: View>: View {

    // MARK: Properties

    private let content: Content
    private let ignoresSafeArea: Bool

    // MARK: Initialization

    init(
        ignoresSafeArea: Bool = false,
        @ViewBuilder content: () -> Content
    ) {
        self.ignoresSafeArea = ignoresSafeArea
        self.content = content()
    }

    // MARK: View Body

    var body: some View {
        content
            .background {
                if ignoresSafeArea {
                    AppTheme.Colors.background.ignoresSafeArea()
                } else {
                    AppTheme.Colors.background
                }
            }
    }
}
