import SwiftUI

struct EventHandlerView: View {
    @Bindable var eventViewModel: EventViewModel
    @Bindable var editFormViewModel: EditFormViewModel
    @Bindable var day: Day
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Info about Event") {
                    Text(day.event?.title ?? "")
                        .font(.headline)
                    Text(day.event?.detail ?? "")
                        .font(.subheadline)
                }
                Section("Delete Event") {
                    Button(action: {
                        dismiss()
                        eventViewModel.deleteEvent(day: day)
                        day.status = .normal
                    }) {
                        Label("Delete Event",
                              systemImage: "trash")
                        Text(day.date.formatted(date: .complete, time: .omitted))
                            .font(.caption2)
                    }
                }
                Section("Edit Event") {
                    Button(action: {
                        editFormViewModel.showEditForm.toggle()
                    }) {
                        Label("Edit Event",
                              systemImage: "pencil")
                    }.sheet(isPresented: $editFormViewModel.showEditForm) {
                        EventEditForm(eventViewModel: eventViewModel, editFormViewModel: editFormViewModel, day: day)
                    }
                }
            }
        }
    }
}
