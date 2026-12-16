import Foundation
public enum InstructionTableMode {
    public static func labeled(rows: [[String]]) -> Bool {
        let table = rows.filter { !$0.isEmpty }
        guard table.count >= 2 else { return false }
        let headers = table[0]
        let headerValid = headers.allSatisfy { !$0.isEmpty && $0.count <= 60 }
        let rectangular = table.dropFirst().allSatisfy { $0.count == headers.count }
        return headerValid && rectangular
    }
}
