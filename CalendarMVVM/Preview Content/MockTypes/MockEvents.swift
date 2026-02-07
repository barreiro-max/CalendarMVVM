extension Event {
    static var mock: Event {
        let event = Event(title: "Some event title", detail: "Some detail for event")
        return event
    }
    
    static var mocks: [Event] {
        let events = [
            Event(
                title: "Birthday",
                detail: "Some detail for birthday"
            ),
            Event(
                title: "Title",
                detail: "Some detail for title"
            ),
            Event(
                title: "Some other title",
                detail: "Some detail for other event"
            ),
            Event(
                title: "Some another title",
                detail: "Some detail for another event"
            ),
        ]
        return events
    }
}
