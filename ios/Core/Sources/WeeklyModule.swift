import Foundation
public enum WeeklyModule {
    public static func index(_ names: [String]) -> Int? {
        for (offset, name) in names.enumerated() {
            if !name.lowercased().contains("resources") {
                return offset
            }
        }
        return nil
    }
}
