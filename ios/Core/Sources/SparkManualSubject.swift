import Foundation
public enum SparkManualSubject {
    public static func update(record: [String: String], title: String, stamp: String) -> [String: String] {
        var updated = record
        updated["title"] = title.trimmingCharacters(in: .whitespacesAndNewlines)
        updated["title_source"] = "manual"
        updated["updated_at"] = stamp
        updated.removeValue(forKey: "title_error")
        return updated
    }
}
