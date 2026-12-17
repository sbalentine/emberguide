import Foundation

public enum SparkResumeQuestions {
    public static func questions(rows: [(String, String)]) -> [String] {
        var collected: [String] = []
        for (status, question) in rows {
            if status == "interrupted" {
                collected.append(question)
            }
        }
        return collected
    }
}
