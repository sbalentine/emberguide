import Foundation

public enum ModuleSubmissionJoin {
    public static func indices(ids: [String?], submissions: [String]) -> [Int?] {
        var result: [Int?] = []
        result.reserveCapacity(ids.count)
        for id in ids {
            guard let id = id else {
                result.append(nil)
                continue
            }
            var match: Int? = nil
            for (index, value) in submissions.enumerated() where value == id {
                match = index
            }
            result.append(match)
        }
        return result
    }
}
