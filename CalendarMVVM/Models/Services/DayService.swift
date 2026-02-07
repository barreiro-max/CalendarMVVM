import Foundation

protocol DayServiceProtocol {
    func createMonth(day: Day) throws -> [Day]
}

struct DayService: DayServiceProtocol {
    func createMonth(day: Day) throws -> [Day] {
        let calendar = Calendar(identifier: .gregorian)
        
        guard let monthInterval = calendar.dateInterval(of: .month, for: day.date) else {
            throw CalendarError.incorrectDate
        }
        
        var days = [Day]()
        var currentDate = monthInterval.start
        let endMonth = monthInterval.end
        
        while currentDate < endMonth {
            let newDay = Day(date: currentDate)
            days.append(newDay)
            currentDate = calendar.date(byAdding: .day, value: 1, to: currentDate) ?? Date()
        }
        return days
    }
}
