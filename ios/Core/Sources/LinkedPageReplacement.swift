import Foundation
public enum LinkedPageReplacement {
    public static func pages(saved: [String], resolved: [String?]) -> [String] {
        let tokens = resolved.compactMap { $0 }
        return tokens.isEmpty ? saved : tokens
    }
}
