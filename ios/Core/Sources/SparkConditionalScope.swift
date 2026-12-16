import Foundation

public enum SparkConditionalScope {
    public static func indices(rows:[(Bool,Bool,Bool,Int)]) -> [Int] {
        var conditional = false
        var indices = [Int]()
        for (index, row) in rows.enumerated() {
            let (heading, restricted, assessment, length) = row
            if heading { conditional = false }
            if restricted { conditional = true }
            if !conditional && assessment && length <= 140 { indices.append(index) }
        }
        return indices
    }
}
