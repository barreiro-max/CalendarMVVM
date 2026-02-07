import SwiftUI

struct EventEditForm: View {
    @Bindable var eventViewModel: EventViewModel
    @Bindable var editFormViewModel: EditFormViewModel
    @Bindable var day: Day
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        Form {
            TextField("New title for event", text: $editFormViewModel.newTitle)
            TextField("New info about event", text: $editFormViewModel.newDetail)
            Button(action: {
                eventViewModel.editEvent(event: &day.event!, newTitle: editFormViewModel.newTitle, newDetail: editFormViewModel.newDetail)
                dismiss()
            }) {
                Text("Edit")
            }
            .padding()
            .buttonStyle(.borderedProminent)
            
        }
    }
}
