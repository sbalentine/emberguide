import Foundation
public enum ModuleEventMerge {
    public static func indices(_ known: [(String, String?, String)], candidates: [(String, String?, String)]) -> [Int] {
        func normalize(_ entry: (String, String?, String)) -> (String, String, String) {
            (entry.0, entry.1 ?? "", entry.2.trimmingCharacters(in: .whitespacesAndNewlines).lowercased())
        }
        let knownEntries = known.map(normalize)
        var accepted: [(String, String, String)] = []
        var result: [Int] = []
        for (index, candidate) in candidates.enumerated() {
            let entry = normalize(candidate)
            let duplicate = (knownEntries + accepted).contains { existing in
                existing.0 == entry.0 &&
                    ((!existing.1.isEmpty && existing.1 == entry.1) || existing.2 == entry.2)
            }
            if !duplicate {
                accepted.append(entry)
                result.append(index)
            }
        }
        return result
    }
}
