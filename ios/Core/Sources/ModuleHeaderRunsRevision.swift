import Foundation
public enum ModuleHeaderRunsRevision {
    public static func runs(headers: [Bool]) -> [[Int]] {
        var groups: [[Int]] = []
        var current: [Int] = []
        for (index, flag) in headers.enumerated() {
            if flag {
                if !current.isEmpty {
                    groups.append(current)
                    current = []
                }
            } else {
                current.append(index)
            }
        }
        if !current.isEmpty {
            groups.append(current)
        }
        return groups
    }
}
