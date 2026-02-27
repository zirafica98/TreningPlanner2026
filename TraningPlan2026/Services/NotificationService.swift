import Foundation
import UserNotifications

final class NotificationService {
    static let shared = NotificationService()
    private init() {}
    
    private let dailyCheckInId = "daily-motivation-23h"
    
    func configureDailyCheckInNotification() {
        let center = UNUserNotificationCenter.current()
        center.requestAuthorization(options: [.alert, .sound, .badge]) { granted, _ in
            guard granted else { return }
            self.scheduleDailyCheckIn()
        }
    }
    
    private func scheduleDailyCheckIn() {
        let center = UNUserNotificationCenter.current()
        
        center.removePendingNotificationRequests(withIdentifiers: [dailyCheckInId])
        
        let content = UNMutableNotificationContent()
        content.title = "Dnevni check-in"
        content.body = "Da li si uspešno odradio današnji plan? Nastavi niz i sutra!"
        content.sound = .default
        
        var dateComponents = DateComponents()
        dateComponents.hour = 23
        dateComponents.minute = 0
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(
            identifier: dailyCheckInId,
            content: content,
            trigger: trigger
        )
        
        center.add(request)
    }
}
