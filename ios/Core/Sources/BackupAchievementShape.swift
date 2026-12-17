import Foundation
public enum BackupAchievementShape {
    public static func valid(threshold: Int?, datesValid: Bool, overridesValid: Bool, labelsValid: Bool) -> Bool {
        guard let threshold = threshold else { return false }
        guard (60...100).contains(threshold) else { return false }
        return datesValid && overridesValid && labelsValid
    }
}
