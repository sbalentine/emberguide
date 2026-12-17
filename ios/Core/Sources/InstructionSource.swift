import Foundation

public enum InstructionSource {
    public static func text(saved: String?, nested: String?, description: String?, event: String?) -> String? {
        if let saved = saved { return saved }
        if let nested = nested { return nested }
        if let description = description { return description }
        return event
    }
}
