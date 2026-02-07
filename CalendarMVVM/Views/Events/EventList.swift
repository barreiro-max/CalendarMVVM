import SwiftUI

struct EventList: View {
    @Bindable var eventViewModel: EventViewModel
    
    var body: some View {
        NavigationStack {
            if eventViewModel.events.isEmpty {
                ContentUnavailableView(
                    "There are no events",
                    systemImage: "magnifyingglass",
                    description: Text("Tap on a date to add a new event")
                )
            } else {
                List {
                    ForEach(eventViewModel.events, id: \.id) { event in
                        Text(event.title)
                            .font(.footnote)
                    }
                }
            }
        }
    }
}

#Preview {
    EventList(eventViewModel: .prev)
}
