import Foundation
public enum ModuleOutstandingGroups {
    public static func counts(groups: [[String?]]) -> [Int] {
        var tally: [Int] = []
        tally.reserveCapacity(groups.count)
        for group in groups {
            var pending = 0
            for status in group {
                if status == "done" || status == "late" {
                    continue
                }
                pending += 1
            }
            tally.append(pending)
        }
        return tally
    }
}
