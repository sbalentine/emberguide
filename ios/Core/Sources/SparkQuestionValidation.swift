import Foundation

public enum SparkQuestionValidation {
    public static func clean(question: String?, limit: Int) -> String? {
        guard let question = question else { return nil }
        let trimmed = question.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.count >= 1, trimmed.count <= limit else { return nil }
        return trimmed
    }
}
