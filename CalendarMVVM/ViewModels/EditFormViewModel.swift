import Foundation

@Observable
class EditFormViewModel {
    var newTitle: String
    var newDetail: String
    var showEditForm: Bool
    
    init(
        newTitle: String = "",
        newDetail: String = "",
        showEditForm: Bool = false
    ) {
        self.newTitle = newTitle
        self.newDetail = newDetail
        self.showEditForm = showEditForm
    }
}
