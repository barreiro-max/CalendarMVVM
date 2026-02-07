import SwiftUI

struct DatesView: View {
    @Bindable var dayViewModel: DayViewModel
    @Bindable var editFormViewModel: EditFormViewModel
    @Bindable var calendarViewModel: CalendarViewModel
    @Bindable var eventViewModel: EventViewModel
    
    let columns = Array(repeating: GridItem(spacing: 1), count: 7)
    
    var body: some View {
        VStack(alignment: .leading) {
            LazyVGrid(columns: columns) {
                Placeholder(end: 3)
                ForEach(calendarViewModel.days, id: \.id) { day in
                    let monthTitle = Calendar.current.monthSymbols[(day.month + 10) % 12]
                    
                    Group {
                        DateView(
                            dayViewModel: dayViewModel,
                            editFormViewModel: editFormViewModel,
                            calendarViewModel: calendarViewModel,
                            eventViewModel: eventViewModel,
                            day: day
                        )
                            .equatable()
                            .preference(key: MonthTitlePreferenceKey.self, value: monthTitle)

                        if !calendarViewModel.isLast(date: day.date) {
                            Placeholder(end: 14)
                        }
                    }
                    .task {
                        if day.id == calendarViewModel.days.last?.id {
                            await calendarViewModel.loadMoreIfNeeded(currentDay: day)
                        }
                        
                    }
                }
            }
        }
    }
}




