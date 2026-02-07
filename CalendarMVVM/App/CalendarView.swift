import SwiftUI

struct CalendarView: View {
    @State var calendarViewModel = CalendarViewModel(
        dayService: DayService()
    )
    @State var eventViewModel = EventViewModel(
        eventService: EventService(),
        notificationService: NotificationService()
    )
    @State var monthViewModel = MonthViewModel()
    @State var dayViewModel = DayViewModel()
    @State var editFormViewModel = EditFormViewModel()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(pinnedViews: [.sectionHeaders]) {
                    Section {
                        DatesView(
                            dayViewModel: dayViewModel,
                            editFormViewModel: editFormViewModel,
                            calendarViewModel: calendarViewModel,
                            eventViewModel: eventViewModel
                        )
                        .onPreferenceChange(MonthTitlePreferenceKey.self) { value in
                            monthViewModel.monthTitle = value
                        }
                    } header: {
                        WeekdayView(
                            calendarViewModel: calendarViewModel,
                            monthViewModel: monthViewModel
                        )
                    }
                }
            }
            .scrollIndicators(.hidden)
            .navigationTitle("My Calendar")
            .toolbar {
                Button("Events") {
                    eventViewModel.showEventList.toggle()
                }
                .sheet(isPresented: $eventViewModel.showEventList) {
                    EventList(eventViewModel: eventViewModel)
                }
            }
        }
        .task {
            let firstDateOfYear = calendarViewModel.getFirstDateOfYear()
            let firstDayOfYear = Day(date: firstDateOfYear)
            await calendarViewModel.loadMore(currentDay: firstDayOfYear)
        }
    }
}

#Preview {
    CalendarView()
}
