import Foundation

public enum WeightEditorAssignments {
    public static func merge(existing: [String: String], changes: [String: String], ids: [String]) -> [String: String]? {
        let surviving = Set(ids)
        var assignments: [String: String] = existing.filter { surviving.contains($0.value) }
        for (assignmentKey, category) in changes {
            if category.isEmpty {
                assignments.removeValue(forKey: assignmentKey)
            } else if surviving.contains(category) {
                assignments[assignmentKey] = category
            } else {
                return nil
            }
        }
        return assignments
    }
}
