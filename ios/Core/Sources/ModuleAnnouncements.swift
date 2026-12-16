import Foundation

public enum ModuleAnnouncements {
    public static func texts(notes: [String?]) -> [String] {
        return notes.compactMap { $0 }
    }
}
