import Foundation

public enum BackupManualShape {
    public static func valid(types: [String: String]) -> Bool {
        guard types["courses"] == "object", types["assignments"] == "object" else {
            return false
        }
        return true
    }
}
