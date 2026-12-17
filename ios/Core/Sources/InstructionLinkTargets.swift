import Foundation

public enum InstructionLinkTargets {
    public static func indices(links: [String], saved: [String]) -> [Int?] {
        var result: [Int?] = []
        result.reserveCapacity(links.count)
        for link in links {
            result.append(saved.firstIndex(of: link))
        }
        return result
    }
}
