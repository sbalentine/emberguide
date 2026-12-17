import Foundation
public enum DailyOverviewFailure {
    public static func message(error: String?) -> String {
        if let reason = error {
            return "Spark couldn't prepare today's overview. Reason: \(reason) The normal saved school details are included below."
        }
        return "Today's Spark overview is not ready. The normal saved school details are included below."
    }
}
