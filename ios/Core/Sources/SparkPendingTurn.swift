import Foundation

public enum SparkPendingTurn {
    public static func fields(id: String, question: String, stamp: String) -> [String: String] {
        var turn: [String: String] = [:]
        turn["id"] = id
        turn["status"] = "pending"
        turn["question"] = question
        turn["answer"] = ""
        turn["created_at"] = stamp
        turn["updated_at"] = stamp
        return turn
    }
}
