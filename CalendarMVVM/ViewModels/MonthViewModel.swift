import Observation
@Observable
class MonthViewModel {
    var monthTitle: String
    init(monthTitle: String = "") {
        self.monthTitle = monthTitle
    }
}
