import Foundation

public enum DailyOverviewGate {
    public static func error(enabled: Bool, busy: Bool) -> String? {
        if !enabled {
            return "Enable Include Spark overview before generating it."
        }
        if busy {
            return "An overview is already being generated. Wait for it to finish before trying again."
        }
        return nil
    }
}
