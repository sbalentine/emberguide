public enum ActiveGradeWeights {
    public static func normalized(rows: [(Double, Double)]) -> [Double] {
        let active = rows.map { weight, possible in weight > 0 && possible > 0 ? weight : 0 }
        let total = active.reduce(0, +)
        return total > 0 ? active.map { $0 / total } : active
    }
}
