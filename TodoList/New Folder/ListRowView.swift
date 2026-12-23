import SwiftUI

struct ListRowView: View {
    var item: ItemModel
    @EnvironmentObject var listViewModel: ListViewModel

    var body: some View {
        HStack(alignment: .top) {
            Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                .padding(.top, 4)

            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .strikethrough(item.isCompleted)
                    .font(.body)

                Text(item.date, style: .date) // 👈 Displays the date
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()
        }
        .padding(.vertical, 8)
        .onTapGesture {
            listViewModel.toggleCompletion(for: item)
        }
    }
}

#Preview {
    ListRowView(item: ItemModel(title: "Example", isCompleted: false))
        .environmentObject(ListViewModel())
}
