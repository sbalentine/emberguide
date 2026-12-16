import Foundation

public enum InstructionCommitPlan {
    public static func targets(current: Bool, refreshIdle: Bool) -> [String] {
        guard current else { return [] }
        var stages = ["memory"]
        if refreshIdle { stages.append("disk") }
        return stages
    }
}
