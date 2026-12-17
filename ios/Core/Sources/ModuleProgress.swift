import Foundation
public enum ModuleProgress {
    public static func summary(_ items: [Bool?]) -> String? {
        let requirements = items.compactMap { $0 }
        guard !requirements.isEmpty else { return nil }
        let completed = requirements.filter { $0 == true }.count
        return "\(completed) of \(requirements.count) requirements complete"
    }
}
