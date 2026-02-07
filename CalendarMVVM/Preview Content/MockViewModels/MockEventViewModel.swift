extension EventViewModel {
    static var preview: EventViewModel {
        EventViewModel(
            eventService: EventService.mock,
            notificationService: NotificationService()
        )
    }
}


