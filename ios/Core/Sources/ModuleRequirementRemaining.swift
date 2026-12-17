import Foundation
public enum ModuleRequirementRemaining {
    public static func pending(rows: [(Int, Bool?)]) -> [Int] {
        var result: [Int] = []
        for (identifier, requirement) in rows {
            if let requirement, requirement == false {
                result.append(identifier)
            }
        }
        return result
    }
}
