import Foundation
public enum ModuleLinkLabels {
    public static func labels(links: [(String?, String)]) -> [String] {
        var result: [String] = []
        for (url, label) in links {
            guard let url = url else { continue }
            result.append(label.isEmpty ? url : label)
        }
        return result
    }
}
