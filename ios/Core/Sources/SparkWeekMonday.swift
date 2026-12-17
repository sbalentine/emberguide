import Foundation

public enum SparkWeekMonday {
    /// Days to subtract so the anchor lands on Monday.
    /// Input is a day index where Sunday = 0 ... Saturday = 6.
    public static func offset(sundayBased: Int) -> Int {
        let day = ((sundayBased % 7) + 7) % 7
        return (day + 6) % 7
    }
}
