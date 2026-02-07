import SwiftUI

struct DismissButton: View {
    @Environment(\.dismiss) var dismiss
    var body: some View {
        Button("Cancel", role: .cancel) {
            dismiss()
        }
    }
}

#Preview {
    DismissButton()
}
