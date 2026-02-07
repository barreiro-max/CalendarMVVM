import Foundation
import SwiftUI

@Observable
public class Day: Identifiable {
    @ObservationIgnored public var id: UUID
    @ObservationIgnored public var event: Event?
    @ObservationIgnored public var date: Date
    
    public var status: Status
    
    public var isToday: Bool {
        Calendar(identifier: .gregorian).isDateInToday(self.date)
    }
    
    public var isEvent: Bool {
        return self.event != nil
    }
    
    public init(id: UUID = UUID(),
         date: Date = Date(),
         status: Status = .normal
    ) {
        self.id = id
        self.date = date
        self.status = status
    }
    
    public enum Status {
        case normal
        case event
        case today
        
        var color: Color {
            switch self {
            case .event:
                Color.pink.opacity(0.3)
            case .today:
                Color.green.opacity(0.3)
            case .normal:
                Color.gray.opacity(0.3)
            }
        }
    }
}

extension Day {
    public var month: Int {
        Calendar(identifier: .gregorian).component(.month, from: date)
    }
    public var weekday: Int {
        Calendar(identifier: .gregorian).component(.weekday, from: date)
    }
    public var number: Int {
        Calendar(identifier: .gregorian).component(.day, from: date)
    }
}

extension Day {
    static func == (lhs: Day, rhs: Day) -> Bool {
        lhs.id == rhs.id
    }
}
