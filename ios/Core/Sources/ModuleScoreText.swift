import Foundation

public enum ModuleScoreText {
    public static func text(score: String?, possible: String?) -> String? {
        guard let score = score else { return nil }
        let scoreText = formatNumber(score)
        guard let possible = possible else { return scoreText }
        return "\(scoreText)/\(formatNumber(possible))"
    }

    private static func formatNumber(_ value: String) -> String {
        return value
    }
}
