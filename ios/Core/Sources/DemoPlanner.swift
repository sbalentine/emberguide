import Foundation

/// Local changes are scoped to the bundled demo. Canvas IDs stay stable across edits.
public struct DemoPlanner: Codable, Equatable {
    public struct Note: Codable, Equatable, Identifiable {
        public let id: String
        public var title: String
        public var courseID: String
        public var details: String
        public var due: Date?
        public var completed = false

        public init(id: String = UUID().uuidString, title: String = "", courseID: String = "",
                    details: String = "", due: Date?) {
            self.id = id
            self.title = title
            self.courseID = courseID
            self.details = details
            self.due = due
        }

        public var canSave: Bool {
            due != nil && !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        }
    }

    public private(set) var notes: [Note]

    public init(seed: [TodoItem]) {
        notes = seed.compactMap { item in
            guard let note = item.plannable else { return nil }
            return Note(id: "canvas-\(note.id)", title: note.title, courseID: String(note.courseId),
                        details: TodoDescription.text(note.details, nil), due: note.todoDate)
        }
    }

    public mutating func save(_ note: Note) {
        guard note.canSave else { return }
        var clean = note
        clean.title = clean.title.trimmingCharacters(in: .whitespacesAndNewlines)
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index] = clean
        } else {
            notes.append(clean)
        }
    }

    public mutating func toggle(_ id: String) {
        guard let index = notes.firstIndex(where: { $0.id == id }) else { return }
        notes[index].completed.toggle()
    }
}
