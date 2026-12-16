import Foundation
public enum SparkCourseNotes {
    public static func notes(ids: [String], names: [String: String], fallback: [String: String], notes: [String: String]) -> [[String: String]] {
        var result: [[String: String]] = []
        for id in ids {
            guard let note = notes[id], !note.isEmpty else { continue }
            var entry: [String: String] = ["note": note]
            if let className = names[id] ?? fallback[id] {
                entry["class"] = className
            }
            result.append(entry)
        }
        return result
    }
}
