import Foundation
public enum ChartPointSelection {
    public static func indices(percentages: [Double?]) -> [Int] {
        var selected: [Int] = []
        selected.reserveCapacity(percentages.count)
        for (index, value) in percentages.enumerated() where value != nil {
            selected.append(index)
        }
        return selected
    }
}
