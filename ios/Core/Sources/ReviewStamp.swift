import Foundation
public enum ReviewStamp {
    public static func retained(_ previousScore: Double?, _ previousPossible: Double?, _ stamp: String?, score: Double, possible: Double) -> String? {
        guard let previousScore, let previousPossible else { return nil }
        return (previousScore == score && previousPossible == possible) ? stamp : nil
    }
}
