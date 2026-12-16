import Foundation

public enum ModuleDayPageCount {
    public static func count(titles: [String]) -> Int {
        let weekdays: Set<String> = ["monday", "tuesday", "wednesday", "thursday", "friday"]
        var total = 0
        for title in titles {
            let trimmed = title.trimmingCharacters(in: .whitespaces)
            let firstWord = trimmed.split(whereSeparator: { !$0.isLetter }).first.map(String.init) ?? ""
            if weekdays.contains(firstWord.lowercased()) {
                total += 1
            }
        }
        return total
    }
}
