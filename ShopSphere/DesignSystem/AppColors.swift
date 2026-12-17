import SwiftUI

// MARK: - App Colors

/// Compatibility accessors that forward to the centralized AppTheme palette.
enum AppColors {
    static var primary: Color { AppTheme.Colors.primary }
    static var accent: Color { AppTheme.Colors.accent }
    static var background: Color { AppTheme.Colors.background }
    static var secondaryText: Color { AppTheme.Colors.secondaryText }
}
