import Foundation
public enum BackupEntryChecks {
    public static func error(_ name: String, seen: Set<String>, allowed: Set<String>, directory: Bool, bytes: Int, limit: Int) -> String? {
        if seen.contains(name) {
            return "The backup contains duplicate files."
        }
        if name != "manifest.json" && !allowed.contains(name) {
            return "The backup contains an unsupported file: \(name)."
        }
        if directory || bytes > limit {
            return "The backup contains an invalid file: \(name)."
        }
        return nil
    }
}
