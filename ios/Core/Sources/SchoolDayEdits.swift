import Foundation
public enum SchoolDayEdits {
    public static func valid(_ entries: [String: String], start: String, end: String) -> Bool {
        guard entries.count <= 551 else { return false }
        guard isISO(start), isISO(end) else { return false }
        for (value, kind) in entries {
            guard kind == "school" || kind == "no_school" else { return false }
            guard isISO(value) else { return false }
            guard value >= start && value <= end else { return false }
        }
        return true
    }

    private static func isISO(_ s: String) -> Bool {
        let c = Array(s)
        guard s.range(of: #"^[0-9]{4}-[0-9]{2}-[0-9]{2}$"#, options: .regularExpression) != nil, c.count == 10, c[4] == "-", c[7] == "-" else { return false }
        guard let y = Int(String(c[0..<4])),
              let m = Int(String(c[5..<7])),
              let d = Int(String(c[8..<10])) else { return false }
        guard m >= 1, m <= 12 else { return false }
        let dim = [31, isLeap(y) ? 29 : 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31]
        return d >= 1 && d <= dim[m - 1]
    }

    private static func isLeap(_ y: Int) -> Bool {
        y % 4 == 0 && (y % 100 != 0 || y % 400 == 0)
    }
}
