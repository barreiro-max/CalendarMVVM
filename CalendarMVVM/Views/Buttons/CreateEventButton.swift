import SwiftUI

struct CreateEventButton: View {
    @Environment(\.dismiss) var dismiss
    
    @Bindable var eventViewModel: EventViewModel
    @Bindable var day: Day
        
    var body: some View {
        Button("Add") {
            eventViewModel.createAndBindEventToDay(
                title: eventViewModel.titleEvent,
                detail: eventViewModel.infoEvent,
                for: day,
                permission: eventViewModel.getReminder
            )
            day.status = .event
            dismiss()
        }
        .disabled(eventViewModel.titleEvent.isEmpty || eventViewModel.titleEvent.isEmpty)
    }
}
