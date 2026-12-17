import Foundation

public enum SparkClassNoteIDs {
    public static func valid(ids: [String]) -> Bool {
        guard ids.count <= 100 else { return false }
        return ids.allSatisfy { id in
            let scalarCount = id.unicodeScalars.count
            return scalarCount >= 1 && scalarCount <= 100
        }
    }
}
