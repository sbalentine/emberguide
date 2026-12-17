import Foundation

public enum LinkedPageVisibility {
    public static func allowed(locked: Bool?, published: Bool?) -> Bool {
        if locked == true {
            return false
        }
        if published == false {
            return false
        }
        return true
    }
}
