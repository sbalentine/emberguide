/// Checks metadata for already bounded entries. This does not authorize a restore.
/// The archive reader must also enforce these limits while decompressing.
public enum BackupPreflight {
    public typealias Entry = (name: String, directory: Bool, declared: Int, actual: Int)
    public static func error(entries: [Entry], version: Int, manifestFiles: [String]?) -> String? {
        let names = BackupPayloadNames.names()
        let allowed = Set(names)
        let limit = 10 * 1024 * 1024
        var total = 0
        var seen = Set<String>()
        for entry in entries {
            guard entry.declared >= 0, entry.actual >= 0 else {
                return "The backup contains an invalid file: \(entry.name)."
            }
            if let error = BackupEntryChecks.error(entry.name, seen: seen, allowed: allowed,
                    directory: entry.directory, bytes: entry.declared, limit: limit) {
                return error
            }
            if let error = BackupByteLimits.error(entry.name, size: entry.actual, prior: total,
                    perFile: limit, total: 25 * 1024 * 1024) {
                return error
            }
            total += entry.actual
            seen.insert(entry.name)
        }
        guard seen.remove("manifest.json") != nil else { return "The backup manifest is missing." }
        guard let expected = BackupSchemaFiles.required(names, version: version) else {
            return "This backup version is not supported."
        }
        return BackupManifestNames.error(expected: expected, entries: Array(seen), manifest: manifestFiles)
    }
}
