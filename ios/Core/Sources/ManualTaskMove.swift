import Foundation

public enum ManualTaskMove {
    public static func move(owners: [String: String], task: String, to: String, valid: [String]) -> [String: String]? {
        let taskKey = task.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !taskKey.isEmpty else { return nil }
        guard taskKey.count <= 255 else { return nil }
        guard owners.keys.contains(taskKey) else { return nil }

        let courseKey = to.trimmingCharacters(in: .whitespacesAndNewlines)
        guard valid.contains(courseKey) else { return nil }

        var updated = owners
        updated[taskKey] = courseKey
        return updated
    }
}
