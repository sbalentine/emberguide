import Foundation
public enum BackupMetadataMatch {
    public static func error(_ name: String, content: String, digest: String, expectedBytes: Int?, expectedDigest: String?) -> String? {
        let actualBytes = content.utf8.count
        if let expectedBytes, expectedBytes == actualBytes, expectedDigest == digest {
            return nil
        }
        return "Backup verification failed for \(name)."
    }
}
