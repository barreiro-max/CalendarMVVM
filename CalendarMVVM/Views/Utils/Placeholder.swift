import SwiftUI

struct Placeholder: View {
    var start: Int = 0
    var end: Int
    var body: some View {
        ForEach(start..<end, id: \.self) { _ in
            Color.clear.frame(width: 50, height: 50)
                .id(UUID())
        }
    }
}

#Preview {
    Placeholder(end: 3)
}
