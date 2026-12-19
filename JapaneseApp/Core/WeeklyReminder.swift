import Foundation
import Observation
import UserNotifications

/// An optional weekly notification that opens the weekly summary. It is a local notification scheduled
/// on this device: the app asks permission first, sends nothing anywhere and its text holds no study data.
enum WeeklyReminder {
    static let storageKey = "weeklyReminder"
    static let identifier = "weekly-summary"
    /// Sunday evening, 6 pm, in the learner's own time zone.
    static let weekday = 1
    static let hour = 18

    /// Asks for permission if needed and schedules the reminder. Returns false when notifications are not allowed.
    static func enable() async -> Bool {
        let center = UNUserNotificationCenter.current()
        let granted = (try? await center.requestAuthorization(options: [.alert, .sound])) ?? false
        guard granted else { return false }
        let content = UNMutableNotificationContent()
        content.title = "Your week in Japanese"
        content.body = "Your weekly summary is ready: what you learned, what needs work and what to do next."
        content.sound = .default
        content.userInfo = ["open": "weekly"]
        var when = DateComponents()
        when.weekday = weekday
        when.hour = hour
        let trigger = UNCalendarNotificationTrigger(dateMatching: when, repeats: true)
        center.removePendingNotificationRequests(withIdentifiers: [identifier])
        do {
            try await center.add(UNNotificationRequest(identifier: identifier, content: content, trigger: trigger))
            return true
        } catch {
            return false
        }
    }

    static func disable() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [identifier])
    }

    /// Set when the learner taps the reminder; the root view opens the summary and clears it.
    @MainActor
    @Observable
    final class Inbox {
        static let shared = Inbox()
        var openSummary = false
    }

    /// Receives taps on the reminder. Set as the notification delegate at launch.
    final class Handler: NSObject, UNUserNotificationCenterDelegate {
        static let shared = Handler()

        func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse,
                                    withCompletionHandler completionHandler: @escaping () -> Void) {
            let open = response.notification.request.content.userInfo["open"] as? String == "weekly"
            Task { @MainActor in
                if open { Inbox.shared.openSummary = true }
                completionHandler()
            }
        }

        func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification,
                                    withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
            completionHandler([.banner, .sound])
        }
    }
}
