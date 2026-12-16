import Foundation
public enum BackupHistoryShape {
    public static func valid(countTypes: [String]?, badgesValid: Bool) -> Bool {
        guard let countTypes = countTypes else { return false }
        guard badgesValid else { return false }
        return countTypes.allSatisfy { $0.lowercased() == "integer" }
    }
}
