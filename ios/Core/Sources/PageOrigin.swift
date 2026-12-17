import Foundation

public enum PageOrigin {
    public static func path(_ link: String, base: String) -> String? {
        guard !link.isEmpty, !link.contains("\\"), let site = CanvasOrigin.normalize(base),
              let root = URL(string:site + "/"),
              let url = URL(string:link,relativeTo:root),
              let c = URLComponents(url:url,resolvingAgainstBaseURL:true),
              CanvasOrigin.origin(c) == site, c.fragment == nil,
              !c.percentEncodedPath.hasPrefix("//") else { return nil }
        let path = c.percentEncodedPath.isEmpty ? "/" : c.percentEncodedPath
        return path + (c.percentEncodedQuery.map { "?" + $0 } ?? "")
    }
}
