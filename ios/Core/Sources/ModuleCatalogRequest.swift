import Foundation
public enum ModuleCatalogRequest {
    public static func path(course: String) -> String {
        let unreserved: Set<Character> = Set("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-_.~")
        var escaped = ""
        for character in course {
            if unreserved.contains(character) {
                escaped.append(character)
            } else {
                for byte in Array(String(character).utf8) {
                    escaped += String(format: "%%%02X", byte)
                }
            }
        }
        return "/api/v1/courses/" + escaped + "/modules?include%5B%5D=items&include%5B%5D=content_details&per_page=100"
    }
}
