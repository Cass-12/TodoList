import Foundation

class ListViewModel: ObservableObject {
    @Published var items: [ItemModel] = [] {
        didSet {
            saveItems()
        }
    }

    private let itemsKey = "todo_items"

    init() {
        loadItems()
    }

    // ➕ Add new item with date
    func addItem(title: String, date: Date) {
        let newItem = ItemModel(title: title, isCompleted: false, date: date)
        items.append(newItem)
    }

    // ✅ Toggle checkmark
    func toggleCompletion(for item: ItemModel) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index] = item.toggleCompletion()
        }
    }

    // 🗑 Delete item by swipe (IndexSet)
    func deleteItem(IndexSet: IndexSet) {
        items.remove(atOffsets: IndexSet)
    }

    // 🗑 Delete item by reference
    func deleteItem(at item: ItemModel) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items.remove(at: index)
        }
    }

    // ✏️ Update item title and date
    func updateItem(item: ItemModel, newTitle: String, newDate: Date) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index] = item.update(title: newTitle, date: newDate)
        }
    }

    // 🔃 Reorder items
    func moveItem(from: IndexSet, to: Int) {
        items.move(fromOffsets: from, toOffset: to)
    }

    // 🔁 Sort: first by completion, then by title
    func sortItems() {
        items.sort {
            if $0.isCompleted == $1.isCompleted {
                return $0.title.lowercased() < $1.title.lowercased()
            }
            return !$0.isCompleted && $1.isCompleted
        }
    }

    // 📥 Load items from UserDefaults
    private func loadItems() {
        guard let data = UserDefaults.standard.data(forKey: itemsKey),
              let decoded = try? JSONDecoder().decode([ItemModel].self, from: data)
        else {
            self.items = []
            return
        }

        self.items = decoded
    }

    // 💾 Save items to UserDefaults
    private func saveItems() {
        if let data = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(data, forKey: itemsKey)
        }
    }
}
