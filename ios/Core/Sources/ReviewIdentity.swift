import Foundation

public enum ReviewIdentity {
    public static func key(course: String, assignment: String) -> String {
        return "[" + encode(course) + "," + encode(assignment) + "]"
    }

    private static func encode(_ value: String) -> String {
        var out = "\""
        for scalar in value.unicodeScalars {
            switch scalar {
            case "\"": out += "\\\""
            case "\\": out += "\\\\"
            case "\n": out += "\\n"
            case "\r": out += "\\r"
            case "\t": out += "\\t"
            default: out.unicodeScalars.append(scalar)
            }
        }
        out += "\""
        return out
    }
}
