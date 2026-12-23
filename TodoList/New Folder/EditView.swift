import SwiftUI

struct EditView: View {
    var item: ItemModel
    @Binding var isShowing: Bool
    @EnvironmentObject var listViewModel: ListViewModel
    @Environment(\.colorScheme) var colorScheme

    @State private var newTitle: String = ""
    @State private var newDate: Date = Date()

    var body: some View {
        ZStack {
            VisualEffectBlur(
                blurStyle: colorScheme == .dark
                    ? .systemUltraThinMaterialDark
                    : .systemUltraThinMaterialLight
            )
            .ignoresSafeArea()
            .onTapGesture {
                isShowing = false
            }

            VStack(spacing: 16) {
                Text("Edit Task")
                    .font(.headline)

                TextField("Edit task title...", text: $newTitle)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)

                DatePicker("Edit Date", selection: $newDate, displayedComponents: [.date])
                    .datePickerStyle(.compact)
                    .padding(.horizontal)

                Button(action: saveChanges) {
                    Text("Save Changes".uppercased())
                        .foregroundColor(.white)
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.black)
                        .cornerRadius(12)
                }
            }
            .padding()
            .frame(maxWidth: 350)
            .background(.ultraThinMaterial)
            .cornerRadius(20)
            .shadow(radius: 10)
            .offset(y: -50)
        }
        .onAppear {
            newTitle = item.title
            newDate = item.date
        }
    }

    func saveChanges() {
        if !newTitle.trimmingCharacters(in: .whitespaces).isEmpty {
            listViewModel.updateItem(item: item, newTitle: newTitle, newDate: newDate)
            isShowing = false
        }
    }
}
