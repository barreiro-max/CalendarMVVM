import Foundation

extension CalendarViewModel {
    static var prev: CalendarViewModel {
        let vm = CalendarViewModel(dayService: DayService())
        Task {
            await vm.loadMore(currentDay: Day())
        }
        return vm
    }
}

extension EventViewModel {
    static var prev: EventViewModel {
        let evm = EventViewModel(eventService: EventService(), notificationService: NotificationService())
        for i in 0...4 {
            let event = evm.createEvent(title: "The \(i) event", detail: "The \(i) detail")
            let date = Date().addingTimeInterval(TimeInterval(i * 10000))
            let day = Day(date: date)
            evm.bindToDay(event: event, for: day)
        }
        return evm
    }
}
