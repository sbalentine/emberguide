import Foundation

public enum BackupRecipientMigration {
    public static func raw(modern: String?, legacy: String?) -> String {
        if let modern { return modern }
        return legacy ?? ""
    }
}
