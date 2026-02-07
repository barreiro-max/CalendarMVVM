import SwiftUI

struct DateView: View, Equatable {
    @Bindable var dayViewModel: DayViewModel
    @Bindable var editFormViewModel: EditFormViewModel
    @Bindable var calendarViewModel: CalendarViewModel
    @Bindable var eventViewModel: EventViewModel
    
    @Bindable var day: Day
    
    var body: some View {
        Text("\(day.number)")
            .padding()
            .frame(width: 50, height: 50)
            .font(
                .system(size: 13, weight: .medium)
            )
            .foregroundStyle(day.isToday ? .white : .secondary)
            .background(day.isToday ? .green.opacity(0.3) : day.status.color)
            .onLongPressGesture(minimumDuration: 0.45, maximumDistance: 25) {
                dayViewModel.selectedDay = day
            }
            .onTapGesture {
                dayViewModel.selectedDay = day
            }
            .sheet(item: $dayViewModel.selectedDay) { day in
                if day.event == nil {
                    EventForm(eventViewModel: eventViewModel, day: day)
                } else {
                    EventHandlerView(eventViewModel: eventViewModel, editFormViewModel: editFormViewModel, day: day)
                }
            }
    }
}

extension DateView {
    static func == (lhs: DateView, rhs: DateView) -> Bool {
        lhs.day == rhs.day
    }
}

