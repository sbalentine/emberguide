import Foundation
public enum DailyOverviewShape {
    public static func valid(present: Bool, bulletsValid: Bool, generatedDay: String?, day: String, canvasType: String?) -> Bool {
        guard present else { return true }
        guard bulletsValid else { return false }
        guard let generatedDay else { return false }
        guard generatedDay == day else { return false }
        if let canvasType { return !canvasType.isEmpty }
        return true
    }
}
