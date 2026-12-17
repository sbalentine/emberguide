import Foundation
public enum SparkModelChoice {
    private static let stateOrder = ["loaded", "sleeping"]

    public static func index(_ models: [(state: String, context: Int)]) -> Int? {
        var bestIndex: Int?
        var bestKey: (Int, Int, Int)?
        for (position, model) in models.enumerated() {
            let rank = stateOrder.firstIndex(of: model.state) ?? stateOrder.count
            let key = (rank, ~model.context, position)
            if bestKey == nil || key < bestKey! {
                bestKey = key
                bestIndex = position
            }
        }
        return bestIndex
    }
}
