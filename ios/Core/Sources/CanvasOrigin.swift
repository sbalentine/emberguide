import Foundation

public enum CanvasOrigin {
    public static func normalize(_ raw: String) -> String? {
        let text = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let c = URLComponents(string: text), c.percentEncodedPath.allSatisfy({ $0 == "/" }),
              c.query == nil, c.fragment == nil else { return nil }
        return origin(c)
    }

    static func origin(_ c: URLComponents) -> String? {
        guard c.scheme?.lowercased() == "https", c.user == nil, c.password == nil,
              let host = c.percentEncodedHost?.lowercased(), !host.isEmpty,
              !host.contains("%"), (1...65535).contains(c.port ?? 443) else { return nil }
        return "https://" + host + ((c.port ?? 443) == 443 ? "" : ":\(c.port!)")
    }
}
