import Foundation

public enum ModulePagination {
    public static func needed(included: Int?, expected: Int?) -> Bool {
        guard let includedCount = included else { return true }
        let expectedCount = expected ?? 0
        return includedCount < expectedCount
    }
}
