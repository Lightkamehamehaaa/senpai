import SwiftUI
import UserNotifications

@main
struct JapaneseApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @State private var model = AppModel()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(model)
        }
        .commands {
            // Keyboard shortcuts for iPad with a keyboard, also listed in the iPadOS menu bar.
            CommandMenu("Study") {
                Button("Home") { model.tab = .home }.keyboardShortcut("1")
                Button("Words") { model.tab = .words }.keyboardShortcut("2")
                Button("Kana and Kanji") { model.tab = .kana }.keyboardShortcut("3")
                Button("Grammar") { model.tab = .grammar }.keyboardShortcut("4")
                Button("Search") { model.tab = .search }.keyboardShortcut("f")
                Button("Review") { model.tab = .home; model.showReview = true }.keyboardShortcut("5")
                Divider()
                Button("Settings") { model.showSettings = true }.keyboardShortcut(",")
            }
        }
    }
}

/// Sets up the notification handler at launch, so tapping the weekly reminder opens the summary.
final class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
        UNUserNotificationCenter.current().delegate = WeeklyReminder.Handler.shared
        return true
    }
}
