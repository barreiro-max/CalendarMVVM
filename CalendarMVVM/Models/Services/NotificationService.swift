import UserNotifications

protocol Notificated {
    func schedule(event: Event, scheduledDate: Date)
    func cancel(for event: Event)
    func remind(for event: Event)
}

struct NotificationService: Notificated {
    
    func schedule(event: Event, scheduledDate: Date) {
        let center = UNUserNotificationCenter.current()
        
        let content = UNMutableNotificationContent()
        content.title = "Your scheduled event: \(event.title) has arrived"
        content.body = "Reminder"
        content.sound = .default
        
        var calendar = Calendar.current
        calendar.timeZone = .current
        let dateComponents = calendar.dateComponents([.year, .month, .day, .hour, .minute, .second], from: scheduledDate)
        
        let trigger = UNCalendarNotificationTrigger(
            dateMatching: dateComponents,
            repeats: false
        )
        
        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: trigger
        )
        center.add(request) { error in
            if let error {
                print("Error adding notification", error)
            } else {
                print("Notification has been added")
            }
        }
    }
    
    func remind(for event: Event) {
        
    }

    func cancel(for event: Event) {
        
    }

}
