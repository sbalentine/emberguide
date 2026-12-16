import Foundation
public enum GradePalette {
    public static func ranks(weights: [Double]) -> [Int] {
        let distinct = Array(Set(weights)).sorted(by: >)
        return weights.map { weight in
            let rank = distinct.firstIndex(of: weight) ?? 0
            return min(rank, 4)
        }
    }
}
