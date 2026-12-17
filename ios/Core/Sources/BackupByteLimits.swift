import Foundation

public enum BackupByteLimits {
    public static func error(_ name: String, size: Int, prior: Int, perFile: Int, total: Int) -> String? {
        if size > perFile {
            return "The backup file \(name) is too large."
        }
        if prior > total - size {
            return "The backup expands beyond 25 MB."
        }
        return nil
    }
}
