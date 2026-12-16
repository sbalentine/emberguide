import Foundation
public enum BackupManifestNames {
    public static func error(expected: [String], entries: [String], manifest: [String]?) -> String? {
        let sortedExpected = expected.sorted()
        let sortedEntries = entries.sorted()
        if sortedExpected != sortedEntries {
            return "The backup file list is incomplete or invalid."
        }
        guard let manifestFiles = manifest else {
            return "The backup manifest does not match its files."
        }
        if manifestFiles.sorted() != sortedEntries {
            return "The backup manifest does not match its files."
        }
        return nil
    }
}
