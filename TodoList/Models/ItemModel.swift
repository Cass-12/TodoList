import Foundation

struct ItemModel: Identifiable, Equatable, Codable {
    let id: String
    let title: String
    let isCompleted: Bool
    let date: Date  // ← New date field

    init(id: String = UUID().uuidString, title: String, isCompleted: Bool = false, date: Date = Date()) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
        self.date = date
    }

    func toggleCompletion() -> ItemModel {
        return ItemModel(id: self.id, title: self.title, isCompleted: !self.isCompleted, date: self.date)
    }

    func updateTitle(_ newTitle: String) -> ItemModel {
        return ItemModel(id: self.id, title: newTitle, isCompleted: self.isCompleted, date: self.date)
    }

    func updateDate(_ newDate: Date) -> ItemModel {
        return ItemModel(id: self.id, title: self.title, isCompleted: self.isCompleted, date: newDate)
    }

    func update(title: String, date: Date) -> ItemModel {
        return ItemModel(id: self.id, title: title, isCompleted: self.isCompleted, date: date)
    }
}
