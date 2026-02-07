import SwiftUI

struct MonthTitleView: View {
    @Bindable var monthViewModel: MonthViewModel
    var body: some View {
        Text(monthViewModel.monthTitle)
            .frame(maxWidth: .infinity)
            .padding()
            .font(.largeTitle.bold())
            .foregroundStyle(.white)
            .background(.red ,in: .buttonBorder)
    }
}

#Preview {
    MonthTitleView(monthViewModel: MonthViewModel())
}
