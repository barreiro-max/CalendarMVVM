import Foundation

public struct Event: Identifiable, Hashable {
    public var id: UUID
    public var title: String
    public var detail: String
    
    public init(id: UUID = UUID(),
         title: String = "New event",
         detail: String = "Some event detail"
    ) {
        self.id = id
        self.title = title
        self.detail = detail
    }
}

extension Event {
    public static func == (lhs: Event, rhs: Event) -> Bool {
        lhs.id == rhs.id
    }
}
