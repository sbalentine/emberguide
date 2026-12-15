import Foundation
public enum DigestWork {
    public static func indices(_ rows: [(course: String, id: String?, name: String, day: Int, minute: Int, done: Bool)], day: Int) -> [Int] {
        var seen = Set<String>()
        var selected: [Int] = []
        for (index, row) in rows.enumerated() {
            guard row.day == day, row.done == false else { continue }
            let key = "\(row.course):\(row.id ?? row.name)"
            guard seen.insert(key).inserted else { continue }
            selected.append(index)
        }
        return selected.sorted { left, right in
            let l = rows[left]
            let r = rows[right]
            if l.minute != r.minute { return l.minute < r.minute }
            if l.name != r.name { return l.name < r.name }
            return left < right
        }
    }
}
