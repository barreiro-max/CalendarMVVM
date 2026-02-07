import SwiftUI
import WidgetKit
import Foundation

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> DayEntry {
        DayEntry(date: Date())
    }
        
    func getSnapshot(in context: Context,
                     completion: @escaping (DayEntry) -> Void
    ) {
        let entry = DayEntry(date: Date())
        completion(entry)
    }
    func getTimeline(in context: Context,
                     completion: @escaping (Timeline<DayEntry>) -> Void
    ) {
        let entries: [DayEntry] = [
            DayEntry(date: Date())
        ]
        
        let timeline = Timeline(entries: entries, policy: .atEnd)
        completion(timeline)
    }
}

struct CalendarEntryView: View {
    let entry: DayEntry
    
    var body: some View {
        let weekday = Calendar.current.shortWeekdaySymbols[Calendar.current.component(
            .weekday,
            from: entry.date
        ) - 1]
        let monthTitle = Calendar.current.shortMonthSymbols[Calendar.current.component(
            .month,
            from: entry.date
        ) - 1]
        VStack(spacing: -10) {
            HStack {
                Text(weekday)
                    .foregroundStyle(.white.opacity(0.5))
                Text(monthTitle)
                    .foregroundStyle(.red.opacity(0.8))
            }
            
            .font(.system(size: 28, weight: .medium))
            
            Spacer()
            let day = Calendar.current.component(.day, from: entry.date).description
            Text(day)
                .padding(.bottom, -15)
                .font(.system(size: 100, weight: .medium))
                .multilineTextAlignment(.center)
                .foregroundStyle(.white)
        }
    }
}

struct CalendarWidget: Widget {
    let kind: String = "CalendarWidget"
    
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            CalendarEntryView(entry: entry)
                .containerBackground(.black.gradient.opacity(0.85), for: .widget)
        }
        .configurationDisplayName("My Calendar Widget")
        .description("Use this for to know current date!")
    }
}

struct DayEntry: TimelineEntry {
    var date: Date
}


#Preview(as: .systemSmall) {
    CalendarWidget()
} timeline: {
    DayEntry(date: Date())
}
