import Foundation

public enum PlannerDeadlinePriority {
    public static func ids(rows: [(Int, Int?, String)]) -> [Int] {
        rows.sorted { lhs, rhs in
            switch (lhs.1, rhs.1) {
            case (nil, nil):
                break
            case (nil, _):
                return false
            case (_, nil):
                return true
            case let (left?, right?):
                if left != right { return left < right }
            }
            let leftName = lhs.2.lowercased()
            let rightName = rhs.2.lowercased()
            if leftName != rightName { return leftName < rightName }
            return lhs.0 < rhs.0
        }.map { $0.0 }
    }
}
