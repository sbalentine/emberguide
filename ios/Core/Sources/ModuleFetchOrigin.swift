import Foundation

public enum ModuleFetchOrigin {
    public static func source(path: String?, locked: Bool, age: Int?, prefetched: [String]) -> String {
        guard let path = path, !locked else {
            return "skip"
        }
        if let age = age, age < 3600 {
            return "skip"
        }
        return prefetched.contains(path) ? "prefetched" : "fetch"
    }
}
