import Foundation
public enum SparkSubjectRace {
    public static func apply(initial: String?, current: String?) -> Bool {
        let reserved: Set<String> = ["ai", "manual"]
        if let initialSource = initial, reserved.contains(initialSource) {
            return false
        }
        if let currentSource = current, reserved.contains(currentSource) {
            return false
        }
        return true
    }
}
