import Foundation
public enum ReviewScoreChanges {
    public static func invalidated(saved: [String: [Double]], current: [String: [Double]]) -> [String] {
        var changed: [String] = []
        for (key, stamped) in saved {
            guard let now = current[key] else { continue }
            let sameScore = now.count > 0 && now[0] == (stamped.count > 0 ? stamped[0] : 0)
            let samePossible = now.count > 1 && now[1] == (stamped.count > 1 ? stamped[1] : 0)
            if !(sameScore && samePossible) {
                changed.append(key)
            }
        }
        return changed.sorted()
    }
}
