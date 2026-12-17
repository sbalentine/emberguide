import Foundation

public enum BadgeCatalog {
    public static func names(_ group: String) -> [Int: String] {
        let table: [String: [Int: String]] = [
            "on_time": [
                5: "On the Dot",
                10: "Clockwork Kid",
                25: "Deadline Ninja",
                50: "Time Lord"
            ],
            "no_missing": [
                5: "Fresh Start",
                10: "Neat Streak",
                20: "Clean Sweep",
                30: "Slate Champion"
            ],
            "strong_scores": [
                5: "Spark Starter",
                10: "On Fire",
                20: "Meteor Shower",
                30: "Supernova"
            ],
            "graded_assignments": [
                25: "Quest Accepted",
                50: "Quest Collector",
                100: "Century Club",
                200: "Legend of the Backpack"
            ],
            "school_year": [
                25: "Off to Adventure",
                50: "Halfway Hero",
                75: "Final Stretch",
                100: "School Year Conqueror"
            ]
        ]
        return table[group] ?? [:]
    }
}
