import Foundation

public enum ManualDeleteImpact {
    public static func affected(owner: [String: String], course: String) -> [String] {
        owner.filter { $0.value == course }.keys.sorted()
    }
}
