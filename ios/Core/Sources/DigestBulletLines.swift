import Foundation
public enum DigestBulletLines {
    public static func lines(error: String?, bullets: [String], source: String) -> [String] {
        if let error = error {
            return [error]
        }
        var result = bullets.map { "- \($0)" }
        result.append(source)
        return result
    }
}
