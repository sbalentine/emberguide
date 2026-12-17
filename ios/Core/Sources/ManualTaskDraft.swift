import Foundation
public enum ManualTaskDraft {
    public static func valid(name: String, course: String, ids: [String], validDate: Bool) -> Bool {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedName.isEmpty else { return false }
        guard trimmedName.count <= 255 else { return false }
        guard ids.contains(course) else { return false }
        return validDate
    }
}
