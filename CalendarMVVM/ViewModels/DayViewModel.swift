import Foundation

@Observable
class DayViewModel: ObservableObject {
    var selectedDay: Day?
    init(selectedDay: Day? = nil) {
        self.selectedDay = selectedDay
    }
}

