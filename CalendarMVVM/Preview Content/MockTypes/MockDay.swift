import Foundation

extension Day {
    static var mock: Day {
        let date = Calendar.current.date(from: DateComponents(year: 2025, month: 5, day: 1))!
        return Day(date: date)
    }
    
}

