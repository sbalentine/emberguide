public enum BackupOverrideShape {
    public static func valid(types: [String: String], gradingValid: Bool) -> Bool {
        gradingValid && ["canvas", "custom"].allSatisfy { key in
            types[key] == nil || types[key] == "object"
        }
    }
}
