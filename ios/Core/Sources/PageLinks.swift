import Foundation

public enum PageLinks {
    public static func next(_ header: String?) -> String? {
        guard let header = header else { return nil }
        for segment in header.components(separatedBy: ",") {
            if segment.range(of: #";\s*rel="next""#, options: .regularExpression) != nil {
                if let match = segment.range(of: #"<([^>]+)>"#, options: .regularExpression) {
                    let raw = String(segment[match])
                    return String(raw.dropFirst().dropLast())
                }
            }
        }
        return nil
    }
}
