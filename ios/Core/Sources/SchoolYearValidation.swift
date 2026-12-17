import Foundation
public enum SchoolYearValidation {
    public static func error(start: Int?, end: Int?) -> String? {
        guard let startValue = start, let endValue = end else {
            return "Enter valid first and last school dates."
        }
        if endValue < startValue {
            return "The last day of school must be after the first day."
        }
        if endValue - startValue > 550 {
            return "The school year must be 550 days or fewer."
        }
        return nil
    }
}
