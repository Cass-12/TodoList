import SwiftUI

struct Addview: View {
    @Binding var isShowing: Bool
    @EnvironmentObject var listviewModel: ListViewModel
    @Environment(\.colorScheme) var colorScheme
    @State var textFieldText: String = ""
    @State var selectedDate: Date = Date()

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
                Text("Add a Task")
                    .font(.headline)

                TextField("Type Something Here...", text: $textFieldText)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)

                DatePicker("Select Date", selection: $selectedDate, displayedComponents: [.date])
                    .datePickerStyle(.compact)
                    .padding(.horizontal)

                Button(action: saveButtonPressed) {
                    Text("Save".uppercased())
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
    }

    func saveButtonPressed() {
        if !textFieldText.trimmingCharacters(in: .whitespaces).isEmpty {
            listviewModel.addItem(title: textFieldText, date: selectedDate)
            isShowing = false
        }
    }
}
