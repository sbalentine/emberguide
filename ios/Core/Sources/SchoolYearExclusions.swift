import Foundation
public enum SchoolYearExclusions {
    public static func indices(rows: [(Bool, Bool, String?)]) -> [Int] {
        var result: [Int] = []
        for (index, row) in rows.enumerated() {
            let baseSchoolDay = row.0
            let hasClosure = row.1
            let override = row.2
            let effective: Bool
            if let override = override {
                effective = (override == "school")
            } else {
                effective = baseSchoolDay && !hasClosure
            }
            if baseSchoolDay && !effective {
                result.append(index)
            }
        }
        return result
    }
}
