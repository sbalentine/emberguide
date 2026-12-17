import Foundation

public enum DigestOverview {
    public static func valid(_ bullets: [String]) -> Bool {
        guard bullets.count >= 1, bullets.count <= 4 else { return false }
        let words = bullets.joined(separator: " ").split { $0.isWhitespace }.count
        guard words <= 150 else { return false }
        for bullet in bullets {
            if bullet.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty { return false }
            if bullet.unicodeScalars.count > 600 { return false }
        }
        return true
    }
}
