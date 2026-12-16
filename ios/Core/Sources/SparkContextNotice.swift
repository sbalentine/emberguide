import Foundation
public enum SparkContextNotice {
    public static func error(valid: Bool, perNote: Int, total: Int) -> String? {
        if !valid {
            return "Spark context allows up to \(perNote) characters per note and \(total) in total."
        }
        return nil
    }
}
