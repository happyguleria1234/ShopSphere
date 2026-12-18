import SwiftUI

// MARK: - Interactive Dismiss View

/// Wraps a presented screen with an interactive, downward swipe-to-dismiss
/// transition. The content follows the user's finger, scales down slightly,
/// and reveals the background as it moves.
struct InteractiveDismissView<Content: View>: View {

    // MARK: Configuration

    private let dismissalThreshold: CGFloat
    private let maximumScaleReduction: CGFloat
    private let backgroundColor: Color
    private let backgroundOpacity: Double
    private let isDismissEnabled: Bool
    private let onDismiss: () -> Void
    private let content: Content

    // MARK: State

    @State private var dragOffset: CGFloat = 0
    @State private var isDismissing = false

    // MARK: Initialization

    init(
        dismissalThreshold: CGFloat = 140,
        maximumScaleReduction: CGFloat = 0.10,
        backgroundColor: Color = .black,
        backgroundOpacity: Double = 0.45,
        isDismissEnabled: Bool = true,
        onDismiss: @escaping () -> Void,
        @ViewBuilder content: () -> Content
    ) {
        self.dismissalThreshold = dismissalThreshold
        self.maximumScaleReduction = maximumScaleReduction
        self.backgroundColor = backgroundColor
        self.backgroundOpacity = backgroundOpacity
        self.isDismissEnabled = isDismissEnabled
        self.onDismiss = onDismiss
        self.content = content()
    }

    // MARK: View Body

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                backgroundColor
                    .opacity(currentBackgroundOpacity)
                    .ignoresSafeArea()

                content
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .scaleEffect(currentScale, anchor: .center)
                    .offset(y: currentOffset)
                    .contentShape(Rectangle())
                    .gesture(dismissGesture(containerHeight: geometry.size.height))
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .clipped()
        }
    }

    // MARK: Drag Gesture

    private func dismissGesture(containerHeight: CGFloat) -> some Gesture {
        DragGesture(minimumDistance: 8, coordinateSpace: .local)
            .onChanged { value in
                guard isDismissEnabled, !isDismissing else { return }

                // Only allow downward movement. Upward scrolling remains unaffected.
                dragOffset = max(0, value.translation.height)
            }
            .onEnded { value in
                guard isDismissEnabled, !isDismissing else { return }

                let draggedDistance = max(0, value.translation.height)
                let predictedDistance = max(0, value.predictedEndTranslation.height)
                let shouldDismiss = draggedDistance >= dismissalThreshold
                    || predictedDistance >= dismissalThreshold * 1.35

                if shouldDismiss {
                    completeDismissal(containerHeight: containerHeight)
                } else {
                    withAnimation(.spring(response: 0.42, dampingFraction: 0.82)) {
                        dragOffset = 0
                    }
                }
            }
    }

    // MARK: Dismissal Animation

    private func completeDismissal(containerHeight: CGFloat) {
        withAnimation(.spring(response: 0.38, dampingFraction: 0.88)) {
            isDismissing = true
            dragOffset = max(dragOffset, containerHeight)
        }

        // Allow the exit animation to finish before asking the presenter
        // to close the sheet or navigate away.
        Task { @MainActor in
            try? await Task.sleep(nanoseconds: 380_000_000)
            onDismiss()
        }
    }

    // MARK: Animated Values

    private var currentOffset: CGFloat {
        isDismissing ? dragOffset : dragOffset
    }

    private var dragProgress: CGFloat {
        min(dragOffset / max(dismissalThreshold * 2, 1), 1)
    }

    private var currentScale: CGFloat {
        max(0.88, 1 - (dragProgress * maximumScaleReduction))
    }

    private var currentBackgroundOpacity: Double {
        let fadeProgress = Double(dragProgress)
        return backgroundOpacity * (1 - fadeProgress)
    }
}
