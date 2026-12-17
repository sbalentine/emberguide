import Foundation
public enum BackupJournalShape {
    public static func valid(types: [String: String]) -> Bool {
        let required: [String: String] = ["next_id": "integer", "events": "array"]
        for (field, expected) in required {
            guard let actual = types[field], actual == expected else { return false }
        }
        return true
    }
}
