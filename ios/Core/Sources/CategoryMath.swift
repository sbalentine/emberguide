import Foundation
public enum CategoryMath {
    public static func percent(_ categories: [(earned: Double, possible: Double, weight: Double)]) -> Double? {
        var weightedSum = 0.0
        var totalWeight = 0.0

        for category in categories {
            guard category.weight > 0, category.possible > 0 else { continue }
            weightedSum += (category.earned / category.possible) * category.weight
            totalWeight += category.weight
        }

        guard totalWeight > 0 else { return nil }

        let percentage = (weightedSum / totalWeight) * 100
        return (percentage * 10).rounded() / 10
    }
}

/// Shared category totals for snapshots, hypothetical scores and chronological charts.
private struct WeightedTotals {
    var points: [String:(earned:Double, possible:Double)] = [:]

    mutating func add(_ id:String, _ earned:Double, _ possible:Double) {
        let prior = points[id] ?? (0,0)
        points[id] = (prior.0 + earned,prior.1 + possible)
    }

    func percent(_ weights:[String:Double]) -> Double? {
        CategoryMath.percent(weights.compactMap { id,weight in
            guard let row = points[id] else { return nil }
            return (row.earned,row.possible,weight)
        })
    }
}

public enum WeightedCoursePreview {
    public static func percent(rows:[(String?,Double,Double)], weights:[String:Double]) -> Double? {
        var totals = WeightedTotals()
        for (id,score,possible) in rows {
            if let id { totals.add(id,score,possible) }
        }
        return totals.percent(weights)
    }
}

public enum WeightedGradeTimeline {
    public static func series(rows:[(String,Double,Double)], weights:[String:Double]) -> [Double?] {
        var totals = WeightedTotals()
        return rows.map { id,score,possible in
            totals.add(id,score,possible)
            return totals.percent(weights)
        }
    }
}

public enum WeightedSeries {
    public static func values(_ rows:[(category:String,earned:Double,possible:Double)], weights:[String:Double]) -> [Double] {
        let eligible = rows.filter { $0.possible >= 0 && weights[$0.category] != nil }
        return WeightedGradeTimeline.series(rows:eligible,weights:weights).compactMap { $0 }
    }
}

public enum WeightedCategoryBreakdown {
    public static func groups(rows:[(String?,Double,Double)]) -> [String:[Double]] {
        var totals = WeightedTotals()
        for (id,score,possible) in rows {
            if let id { totals.add(id,score,possible) }
        }
        return totals.points.mapValues { [$0.earned,$0.possible] }
    }
}
