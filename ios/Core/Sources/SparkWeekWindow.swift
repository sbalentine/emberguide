import Foundation
public enum SparkWeekWindow {
    public static func indices(seconds: [Int?]) -> [Int] {
        var pairs: [(Int, Int)] = []
        for (index, value) in seconds.enumerated() {
            if let value = value, (0...604800).contains(value) {
                pairs.append((value, index))
            }
        }
        return pairs.sorted { $0.0 == $1.0 ? $0.1 < $1.1 : $0.0 < $1.0 }.map { $0.1 }
    }
}
