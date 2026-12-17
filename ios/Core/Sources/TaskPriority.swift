import Foundation
public enum TaskPriority {
    public static func rank(_ missing: Bool, daysUntilDue: Int) -> Int {
        if missing {
            return 0
        }
        switch daysUntilDue {
        case 0: return 1
        case 1: return 2
        default: return 3
        }
    }
}
