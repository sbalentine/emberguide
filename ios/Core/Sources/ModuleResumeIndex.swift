import Foundation

public enum ModuleResumeIndex {
    public static func first(statuses: [String?]) -> Int? {
        for (index, status) in statuses.enumerated() {
            if status == "done" || status == "late" {
                continue
            }
            return index
        }
        return nil
    }
}
