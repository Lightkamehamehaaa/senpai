import SwiftUI

// Liquid Glass, the look Apple brought in with iOS 26 and refined for readability in iOS 27.
// Bars, tab bars, sheets and toolbars pick it up by themselves when the app is built with Xcode 26
// or later. These helpers add it to the app's own floating controls, and fall back to the older
// material look on iOS 18.

extension View {
    /// A floating panel for short text over the background art, such as the intro note.
    @ViewBuilder func introPanel() -> some View {
        if #available(iOS 26.0, *) {
            self.glassEffect(.regular, in: .rect(cornerRadius: 26))
        } else {
            self.background(.regularMaterial, in: RoundedRectangle(cornerRadius: 26, style: .continuous))
        }
    }

    /// The main action on a screen, like Begin or Start learning.
    @ViewBuilder func primaryGlassButton() -> some View {
        if #available(iOS 26.0, *) {
            self.buttonStyle(.glassProminent)
        } else {
            self.buttonStyle(.borderedProminent)
        }
    }

    /// A quieter action beside the main one, like Skip or Back.
    @ViewBuilder func secondaryGlassButton() -> some View {
        if #available(iOS 26.0, *) {
            self.buttonStyle(.glass)
        } else {
            self.buttonStyle(.bordered)
        }
    }

    /// A round floating button, like the intro's music switch.
    @ViewBuilder func glassCircle() -> some View {
        if #available(iOS 26.0, *) {
            self.glassEffect(.regular.interactive(), in: .circle)
        } else {
            self.background(.ultraThinMaterial, in: Circle())
        }
    }

    /// On iOS 26 and later the tab bar shrinks while you scroll down a list, leaving more room
    /// for the lesson, and comes back when you scroll up.
    @ViewBuilder func tabBarShrinksOnScroll() -> some View {
        if #available(iOS 26.0, *) {
            self.tabBarMinimizeBehavior(.onScrollDown)
        } else {
            self
        }
    }
}
