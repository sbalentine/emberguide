import Foundation

public enum DigestGradeWarnings {
    public static func ids(rows: [(Int, Bool, Bool)]) -> [Int] {
        let flagged = rows.filter { $0.1 || $0.2 }
        let errorIDs = flagged.filter { $0.1 }.map { $0.0 }
        let noticeIDs = flagged.filter { !$0.1 && $0.2 }.map { $0.0 }
        return errorIDs + noticeIDs
    }
}
