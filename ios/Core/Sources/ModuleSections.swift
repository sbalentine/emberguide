import Foundation
public enum ModuleSections {
    public static func groups(_ items: [(header: Bool, indent: Int, title: String)]) -> [[Int]] {
        var groups = [[Int]]()
        var i = 0
        while i < items.count {
            let item = items[i]
            let end = items.indices.dropFirst(i+1).first { items[$0].header } ?? items.count
            if !item.header {
                groups.append(Array(i..<end))
                i = end
                continue
            }
            let children = (i+1)..<end
            if let first = children.first, items[first].indent > item.indent {
                let stop = children.first { items[$0].indent <= item.indent } ?? end
                groups.append(Array(i..<stop))
                i = stop
            } else if children.filter({ items[$0].title.range(of: #"(?i)^\s*(mon|tues|wednes|thurs|fri)day\b"#, options: .regularExpression) != nil }).count >= 2 {
                groups.append([i])
                i += 1
            } else {
                groups.append(Array(i..<end))
                i = end
            }
        }
        return groups
    }
}
