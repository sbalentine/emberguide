import Foundation
public enum ClosureReasonRows {
    public static func labels(reasons:[String],manual:Bool,title:String?) -> [String] {
        if manual {
            return [title ?? "Manual no-school override"]
        }
        var seen = Set<String>()
        var ordered: [String] = []
        for reason in reasons {
            if !seen.contains(reason) {
                seen.insert(reason)
                ordered.append(reason)
            }
        }
        return ordered
    }
}
