import Foundation

public enum CanvasEditSources {
    public static func flatten(grades: [String], submissions: [[String]], missing: [String], upcoming: [String]) -> [String] {
        var resolved: [String] = grades
        for course in submissions {
            resolved.append(contentsOf: course)
        }
        resolved.append(contentsOf: missing)
        resolved.append(contentsOf: upcoming)
        return resolved
    }
}
