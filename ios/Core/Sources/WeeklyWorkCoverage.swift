import Foundation

public enum WeeklyWorkCoverage {
    public static func counts(modules: [[String]]) -> [Int] {
        let workTypes: Set<String> = ["Assignment", "Quiz", "Discussion"]
        return modules.map { module in
            let items = module.filter { $0 != "SubHeader" }
            let work = items.filter { workTypes.contains($0) }
            return work.isEmpty ? items.count : work.count
        }
    }
}
