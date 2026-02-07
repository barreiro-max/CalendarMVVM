import SwiftUI

struct EventForm: View {
    @Bindable var eventViewModel: EventViewModel
    @Bindable var day: Day
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Required fields") {
                    TextField("Title for event", text: $eventViewModel.titleEvent)
                    TextField("Info about event", text: $eventViewModel.infoEvent)
                }
                Section("Current date") {
                    Text("\(day.date.formatted(date: .complete, time: .omitted))")
                        .font(.subheadline)
                }
                Section("Reminder") {
                    Toggle("Receive a reminder", isOn: $eventViewModel.getReminder)
                    
                    if eventViewModel.getReminder {
                        DatePicker("Choose the date", selection: $eventViewModel.selectedDate)
                            .datePickerStyle(.graphical)
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading){
                    DismissButton()
                }
                ToolbarItem(placement: .topBarTrailing) {
                    CreateEventButton(
                        eventViewModel: eventViewModel,
                        day: day
                    )
                }
            }
        }
    }
}
