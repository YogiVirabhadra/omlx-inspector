import AppKit
import SwiftUI

/// A read-only, selectable `NSTextView`. Handles large text far better than SwiftUI `Text`.
/// Scrolls back to the top only when `identity` changes, not when the same content grows.
struct NativeText: NSViewRepresentable {
    let text: String
    let identity: String
    final class Coordinator {
        var identity = ""
        var text = ""
    }
    func makeCoordinator() -> Coordinator { Coordinator() }
    func makeNSView(context: Context) -> NSScrollView {
        // AppKit's own wrapping setup: its text container already tracks the view's width. Setting
        // that here would go through `textContainer`, which AppKit declares `unowned(unsafe)`.
        let scroll = NSTextView.scrollableTextView()
        scroll.autohidesScrollers = true
        scroll.drawsBackground = true
        let view = scroll.documentView as! NSTextView
        view.isEditable = false
        view.isSelectable = true
        view.isRichText = false
        view.font = .monospacedSystemFont(ofSize: 12, weight: .regular)
        view.textContainerInset = NSSize(width: 14, height: 16)
        view.isVerticallyResizable = true
        view.isHorizontallyResizable = false
        view.autoresizingMask = [.width]
        view.minSize = .zero
        view.maxSize = NSSize(width: CGFloat.greatestFiniteMagnitude, height: CGFloat.greatestFiniteMagnitude)
        view.usesFindBar = true
        view.isAutomaticLinkDetectionEnabled = false
        view.setAccessibilityLabel("Event evidence text")
        return scroll
    }
    func updateNSView(_ scroll: NSScrollView, context: Context) {
        guard let view = scroll.documentView as? NSTextView else { return }
        if context.coordinator.text != text || context.coordinator.identity != identity {
            let reset = context.coordinator.identity != identity
            view.string = text
            view.textColor = .textColor
            view.backgroundColor = .textBackgroundColor
            if reset { view.scrollToBeginningOfDocument(nil) }
            context.coordinator.text = text
            context.coordinator.identity = identity
        }
    }
}
