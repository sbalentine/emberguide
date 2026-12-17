import Foundation

public enum PlannerLateOutstanding {
    public static func ids(rows: [(Int, Int?, String)], now: Int) -> [Int] {
        var result: [Int] = []
        for row in rows {
            let identifier = row.0
            guard let due = row.1 else { continue }
            if due < now {
                switch row.2 {
                case "not-submitted", "missing-status":
                    result.append(identifier)
                default:
                    break
                }
            }
        }
        return result
    }
}
