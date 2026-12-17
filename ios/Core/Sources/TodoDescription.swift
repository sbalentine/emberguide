import Foundation
public enum TodoDescription {
    public static func text(_ details: String?, _ description: String?) -> String {
        return details ?? description ?? ""
    }
}
