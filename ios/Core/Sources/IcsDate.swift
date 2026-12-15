import Foundation
public enum IcsDate {
    public static func day(_ raw: String, zone: TimeZone) -> String? {
        let text = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard text.range(of: #"^[0-9]{8}(T[0-9]{6}Z?)?$"#,options:.regularExpression) != nil else {return nil}
        let f = DateFormatter()
        f.calendar = Calendar(identifier:.gregorian)
        f.locale = Locale(identifier:"en_US_POSIX")
        f.timeZone = text.hasSuffix("Z") ? TimeZone(secondsFromGMT:0) : zone
        f.isLenient = false
        f.dateFormat = text.count == 8 ? "yyyyMMdd" : (text.hasSuffix("Z") ? "yyyyMMdd'T'HHmmss'Z'" : "yyyyMMdd'T'HHmmss")
        guard let date = f.date(from:text), f.string(from:date) == text else {return nil}
        f.timeZone = zone
        f.dateFormat = "yyyy-MM-dd"
        return f.string(from:date)
    }
}
