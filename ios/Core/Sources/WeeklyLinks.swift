import Foundation
public enum WeeklyLinks {
    private static let workTypes: Set<String> = ["Assignment", "Discussion", "Quiz"]

    public static func indices(_ types: [String]) -> [Int] {
        let items = types.enumerated().filter { $0.element != "SubHeader" }
        let work = items.filter { workTypes.contains($0.element) }
        return (work.isEmpty ? items : work).map { $0.offset }
    }
}
