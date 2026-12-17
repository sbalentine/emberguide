import Foundation

public enum ScoreThreshold {
    public static func parse(_ value: String?) -> Int? {
        guard let value = value else { return nil }
        let trimmed = value.trimmingCharacters(in: .whitespaces)
        guard let number = Int(trimmed), (60...100).contains(number) else { return nil }
        return number
    }
}
