import Foundation
public enum ClassificationMutation {
    public static func approved(choices: [String: String], assigned: [String: String], sent: [String: String], eligible: [String: String]) -> [String: String] {
        var result: [String: String] = [:]
        for (key, category) in choices {
            guard assigned[key] == nil else { continue }
            guard let current = eligible[key] else { continue }
            guard let submitted = sent[key], submitted == current else { continue }
            result[key] = category
        }
        return result
    }
}
