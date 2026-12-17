import Foundation

public enum ModuleRequirementTransition {
    public static func completed(before: [Int: Bool], after: [Int: Bool]) -> [Int] {
        var transitions: [Int] = []
        for (identifier, previousState) in before where previousState == false {
            if let currentState = after[identifier], currentState == true {
                transitions.append(identifier)
            }
        }
        return transitions.sorted()
    }
}
