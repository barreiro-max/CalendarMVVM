protocol EventLifeHandler {
    func createEvent(title: String, detail: String) -> Event
    func deleteEvent(for day: Day)
}

protocol EventEditor {
    func append(event: Event, for day: Day)
    
    func editEvent(event: inout Event, title: String?, detail: String?)
}

protocol EventHandling: EventLifeHandler, EventEditor { }

struct EventService: EventHandling {
    
    func append(event: Event, for day: Day) {
        day.event = event
    }
    func deleteEvent(for day: Day) {
        day.event = nil
    }
    func createEvent(title: String, detail: String) -> Event {
        Event(title: title, detail: detail)
    }
    func editEvent(event: inout Event, title: String? = nil, detail: String? = nil)  {
        event.title = title ?? event.title
        event.detail = detail ?? event.detail
    }
    
        
    
}
