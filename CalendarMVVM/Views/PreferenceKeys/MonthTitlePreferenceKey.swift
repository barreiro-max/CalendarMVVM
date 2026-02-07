import SwiftUI

struct MonthTitlePreferenceKey: PreferenceKey {
    typealias Value = String
    static var defaultValue: Value = "January"
    
    static func reduce(value: inout Value, nextValue: () -> Value) {
        value = nextValue()
    }
}
