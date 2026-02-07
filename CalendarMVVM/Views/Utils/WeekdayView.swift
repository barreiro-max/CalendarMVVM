import SwiftUI

struct WeekdayView: View {
    @Bindable var calendarViewModel: CalendarViewModel
    @Bindable var monthViewModel: MonthViewModel

    let week = Calendar.current.shortWeekdaySymbols
    let columns = Array(repeating: GridItem(.flexible(), spacing: 1), count: 7)
    
    var body: some View {
        VStack(alignment: .leading) {
            MonthTitleView(monthViewModel: monthViewModel)
            LazyVGrid(columns: columns, spacing: 9) {
                ForEach(week, id: \.self) { weekday in
                    ZStack {
                        Color.blue.opacity(0.35)
                        Text(weekday)
                            .font(.footnote)
                            .frame(width: 30, height: 10)
                            .padding(12)
                            .background(.gray.secondary)
                            .overlay {
                                RoundedRectangle(cornerRadius: 10).stroke(.gray.opacity(0.7), lineWidth: 1)
                            }
                    }
                }
                
            }
        }
    }
}

