import SwiftUI

struct ListView: View {
    @EnvironmentObject var listViewModel: ListViewModel
    @State private var showAddView = false
    @State private var itemToEdit: ItemModel? = nil

    var body: some View {
        ZStack {
            VStack(alignment: .leading, spacing: 0) {
                Text("By Cass")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .padding(.horizontal)

                List {
                    ForEach(listViewModel.items) { item in
                        ListRowView(item: item)
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive) {
                                    listViewModel.deleteItem(at: item)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }

                                Button {
                                    itemToEdit = item
                                } label: {
                                    Label("Edit", systemImage: "pencil")
                                }
                                .tint(.blue)
                            }
                    }
                    .onMove(perform: listViewModel.moveItem)
                }
                .listStyle(PlainListStyle())
            }

            HStack {
                Button(action: {
                    listViewModel.sortItems()
                }) {
                    Image(systemName: "arrow.up.arrow.down")
                        .foregroundColor(.white)
                        .font(.system(size: 16, weight: .bold))
                        .padding()
                        .background(Color.black)
                        .clipShape(Circle())
                        .shadow(radius: 4)
                }
                .padding(.leading, 20)

                Spacer()

                Button(action: {
                    showAddView = true
                }) {
                    Image(systemName: "plus")
                        .foregroundColor(.white)
                        .font(.system(size: 24, weight: .bold))
                        .padding()
                        .background(Color.black)
                        .clipShape(Circle())
                        .shadow(radius: 4)
                }
                .padding(.trailing, 20)
            }
            .padding(.bottom, 10)
            .frame(maxHeight: .infinity, alignment: .bottom)

            // 👇 Floating views with blur overlay
            if showAddView {
                Addview(isShowing: $showAddView)
                    .environmentObject(listViewModel)
                    .zIndex(1)
            }

            if let item = itemToEdit {
                EditView(item: item, isShowing: Binding(
                    get: { itemToEdit != nil },
                    set: { if !$0 { itemToEdit = nil } }
                ))
                .environmentObject(listViewModel)
                .zIndex(1)
            }
        }
        .navigationTitle("Todo List")
    }
}
