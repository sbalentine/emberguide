public enum ModuleTextLimit {
    public static func clip(text: String, limit: Int?) -> String {
        guard let limit, limit >= 0, text.unicodeScalars.count > limit else { return text }
        var prefix = text.unicodeScalars.prefix(limit)
        while let last = prefix.last, [0, 9, 10, 11, 12, 13, 32].contains(last.value) {
            prefix.removeLast()
        }
        return String(prefix) + "…"
    }
}
