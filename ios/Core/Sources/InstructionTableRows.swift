import Foundation

public enum InstructionTableRows {
    public static func pairs(headers: [String], cells: [String]) -> [[String]] {
        var result: [[String]] = []
        for (index, cell) in cells.enumerated() where !cell.isEmpty {
            result.append([headers[index], cell])
        }
        return result
    }
}
