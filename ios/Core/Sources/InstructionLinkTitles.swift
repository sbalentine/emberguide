import Foundation
public enum InstructionLinkTitles {
    public static func labels(links: [(String, String)], pages: [String: String]) -> [String] {
        var result: [String] = []
        for (url, text) in links {
            if let title = pages[url] {
                result.append("\(title) (show saved page)")
            } else {
                result.append(text)
            }
        }
        return result
    }
}
