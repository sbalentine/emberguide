import Foundation
public enum SparkModuleAssessment {
    public static func eligible(delta: Int?, status: String?) -> Bool {
        if let status = status {
            if status == "Graded" || status == "Submitted" {
                return false
            }
        }
        if let delta = delta {
            if delta < 0 {
                return false
            }
        }
        return true
    }
}
