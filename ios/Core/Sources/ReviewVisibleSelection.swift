import Foundation
public enum ReviewVisibleSelection {
    public static func selected(selection: [Int], visible: [Int], done: [Int]) -> [Int] {
        let chosen = Set(selection)
        let completed = Set(done)
        var result: [Int] = []
        for identifier in visible where chosen.contains(identifier) && !completed.contains(identifier) {
            result.append(identifier)
        }
        return result
    }
}
