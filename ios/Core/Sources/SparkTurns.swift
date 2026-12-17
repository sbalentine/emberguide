import Foundation
public enum SparkTurns {
    public static func messages(_ turns: [(status: String, question: String, answer: String)]) -> [[String: String]] {
        var result: [[String: String]] = []
        for turn in turns {
            switch turn.status {
            case "completed":
                result.append(["role": "user", "content": turn.question])
                result.append(["role": "assistant", "content": turn.answer])
            case "pending":
                result.append(["role": "user", "content": turn.question])
            default:
                break
            }
        }
        return result
    }
}
