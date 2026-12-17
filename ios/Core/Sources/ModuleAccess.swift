import Foundation
public enum ModuleAccess {
    public static func allowed(_ path: String?, locked: Bool?) -> Bool {
        return path != nil && locked != true
    }
}
