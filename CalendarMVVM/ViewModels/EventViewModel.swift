import Foundation

@Observable
class EventViewModel: ObservableObject {
    private let eventService: any EventHandling
    private let notificationService: any Notificated
    
    var events: [Event] = []
    
    var titleEvent = ""
    var infoEvent = ""
    
    var selectedDate: Date = Date()
    
    var showEventList = false
    var getReminder = false
    
    init(
        eventService: some EventHandling,
        notificationService: some Notificated
    ) {
        self.eventService = eventService
        self.notificationService = notificationService
    }
    
    func createAndBindEventToDay(
        title: String,
        detail: String,
        for day: Day,
        permission: Bool
    ) {
        let event = createEvent(
            title: title,
            detail: detail
        )
        bindToDay(event: event, for: day)
        clear()
        
        if permission {
            notificationService.schedule(
                event: event,
                scheduledDate: selectedDate
            )
            
        }
    }
    
    func createEvent(
        title: String,
        detail: String
    ) -> Event {
        let newEvent = eventService.createEvent(
            title: title,
            detail: detail
        )
        events.append(newEvent)
        return newEvent
    }
    
    func bindToDay(
        event: Event,
        for day: Day
    ) {
        eventService.append(event: event, for: day)
    }
    
    func deleteEvent(day: Day) {
        events.removeAll { day.event?.id == $0.id }
        eventService.deleteEvent(for: day)
    }
    
    func editEvent(
        event: inout Event,
        newTitle: String,
        newDetail: String
    ) {
        eventService.editEvent(
            event: &event,
            title: newTitle,
            detail: newDetail
        )
    }
    
    func clear() {
        titleEvent = ""
        infoEvent = ""
        getReminder = false
    }
}

