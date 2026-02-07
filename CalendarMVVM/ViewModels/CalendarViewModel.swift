import Foundation

@Observable
class CalendarViewModel {
    var days: [Day] = []
    
    var isLoading = false
    var canLoadMore = true
    
    var calendarError: String = ""
    
    private var dayService: DayServiceProtocol
    
    init(dayService: any DayServiceProtocol) {
        self.dayService = dayService
    }
    
    func isLast(date: Date) -> Bool {
        let calendar = Calendar(identifier: .gregorian)
        guard let nextDate = calendar.date(byAdding: .day, value: 1, to: date) else {
            return false
        }
        return calendar.isDate(date, equalTo: nextDate, toGranularity: .month)
    }
    
    @MainActor
    func loadMore(currentDay: Day) async {
        guard !isLoading, canLoadMore else { return }
        
        isLoading = true 
        defer { isLoading = false }
        
        do {
            let newDays = try dayService.createMonth(day: currentDay)
            
            if newDays.isEmpty {
                canLoadMore = false
            } else {
                days.append(contentsOf: newDays)
            }
            
        } catch {
            self.calendarError = error.localizedDescription
            isLoading = false
        }
        
        
    }
    
    @MainActor
    func loadMoreIfNeeded(currentDay day: Day?) async {
        guard let day = day else {
            var nextDate = day?.date ?? Date()
            nextDate = Calendar.current.date(byAdding: .day, value: 1, to: nextDate)!
            let nextDay = Day(date: nextDate)
            await loadMore(currentDay: nextDay)
            return
        }
        var nextDate = day.date
        nextDate = Calendar.current.date(byAdding: .day, value: 1, to: nextDate)!
        let nextDay = Day(date: nextDate)
        await loadMore(currentDay: nextDay)
    }
    
    func getFirstDateOfYear() -> Date {
        let currentYear = Calendar.current.component(.year, from: .now)
        let comp = DateComponents(year: currentYear, month: 1, day: 1)
        let startDate = Calendar.current.date(from: comp)!
        return startDate
    }
}
