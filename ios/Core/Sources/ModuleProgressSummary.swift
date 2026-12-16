import Foundation

public enum ModuleProgressSummary {
    public static func percent(statuses: [String?]) -> Double? {
        guard !statuses.isEmpty else { return nil }
        let counted = statuses.filter { $0 == "done" || $0 == "late" }.count
        let raw = Double(counted) / Double(statuses.count) * 100.0
        return (raw * 10.0).rounded() / 10.0
    }
}
