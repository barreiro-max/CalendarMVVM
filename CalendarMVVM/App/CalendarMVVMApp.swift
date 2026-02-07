import SwiftUI
import UserNotifications

@main
struct CalendarMVVMApp: App {
    var body: some Scene {
        WindowGroup {
            CalendarView()
                .preferredColorScheme(.dark)
        }
    }
    
    init() {
        let center = UNUserNotificationCenter.current()
        center.requestAuthorization(options: [.alert,.badge,.sound]) {
                success,
                error in
            if let error {
                print(error.localizedDescription)
            }
            print(success.description)
        }
    }
}
