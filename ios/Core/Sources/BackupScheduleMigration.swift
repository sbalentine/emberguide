import Foundation
public enum BackupScheduleMigration {
    public static func enabled(modern: Bool?, legacy: Bool?) -> Bool {
        if let modernValue = modern {
            return modernValue
        }
        if let legacyValue = legacy {
            return legacyValue
        }
        return false
    }
}
