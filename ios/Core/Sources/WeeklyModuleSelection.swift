import Foundation

public enum WeeklyModuleSelection {
    public static func selected(names: [String], items: [[String]]) -> [Int] {
        let workTypes = ["Assignment", "Quiz", "Discussion"]
        guard let moduleIndex = names.firstIndex(where: { !$0.lowercased().contains("resources") }),
              moduleIndex < items.count else { return [] }
        let moduleItems = items[moduleIndex]
        let pages = moduleItems.indices.filter { moduleItems[$0] != "SubHeader" }
        let work = pages.filter { workTypes.contains(moduleItems[$0]) }
        return work.isEmpty ? pages : work
    }
}
