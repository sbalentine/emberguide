import Foundation

public enum CalendarTextFields {
    public static func fields(values: [String: String]) -> [String: String] {
        var result = [String: String]()
        result["title"] = textValue(values["SUMMARY"])
        result["description"] = textValue(values["DESCRIPTION"])
        result["location"] = textValue(values["LOCATION"])
        return result
    }

    private static func textValue(_ raw: String?) -> String {
        guard let raw = raw else { return "" }
        return raw
    }
}
