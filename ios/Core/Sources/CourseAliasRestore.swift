import Foundation
public enum CourseAliasRestore {
    public static func decode(json: String) -> [String: String] {
        guard let data = json.data(using: .utf8),
              let object = (try? JSONSerialization.jsonObject(with: data, options: [])) as? [String: Any] else {
            return [:]
        }
        var mappings = [String: String]()
        for (key, value) in object {
            guard let name = value as? String else {
                return [:]
            }
            mappings[key] = name
        }
        return mappings
    }
}
