import Foundation
public enum ModuleTomorrow {
    public static func include(_ offset: Int?, status: String?) -> Bool {
        guard let offset = offset else { return false }
        if let status = status {
            if status == "done" || status == "late" {
                return false
            }
        }
        return offset == 1
    }
}
