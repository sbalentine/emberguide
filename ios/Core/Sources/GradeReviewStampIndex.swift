import Foundation
public enum GradeReviewStampIndex {
    public static func preserve(stamps: [String: String], old: [String: [Double]], current: [String: [Double]]) -> [String: String] {
        var result = stamps
        for (key, entry) in current where old[key] != entry {
            result[key] = nil
        }
        return result
    }
}
