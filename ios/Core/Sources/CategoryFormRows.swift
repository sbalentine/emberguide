import Foundation

public enum CategoryFormRows {
    public static func parse(_ query: [String:String]) -> [String:[String]]? {
        var result = [String:[String]]()
        let prefix = "grading_category_"
        for (key, value) in query where key.hasPrefix(prefix) && key.hasSuffix("_name") {
            let id = String(key.dropFirst(prefix.count).dropLast(5))
            guard !id.isEmpty, id.utf8.allSatisfy({ (65...90).contains($0) || (97...122).contains($0) || (48...57).contains($0) || $0 == 45 }) else { continue }
            let name = value.trimmingCharacters(in: .whitespacesAndNewlines)
            let weight = (query[prefix + id + "_weight"] ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
            if name.isEmpty && weight.isEmpty { continue }
            guard weight.utf8.allSatisfy({ (48...57).contains($0) || [43,45,46,69,101].contains($0) }),
                  let number = Double(weight), number.isFinite else { return nil }
            result[id] = [name, weight]
        }
        return result
    }
}
