import Foundation

public enum ModuleItemsRequest {
    private static let unreserved = Set("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-._~")
    private static let hexDigits = Array("0123456789ABCDEF")

    public static func path(course: String, module: String) -> String {
        return "/api/v1/courses/\(escapeSegment(course))/modules/\(escapeSegment(module))/items?include%5B%5D=content_details&per_page=100"
    }

    private static func escapeSegment(_ value: String) -> String {
        var output = ""
        for character in value {
            if unreserved.contains(character) {
                output.append(character)
            } else {
                for byte in String(character).utf8 {
                    output.append("%")
                    output.append(hexDigits[Int(byte >> 4)])
                    output.append(hexDigits[Int(byte & 0x0F)])
                }
            }
        }
        return output
    }
}
