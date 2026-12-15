import Foundation

public enum FixtureLoader {
    public static func makeDecoder() -> JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return decoder
    }

    public static func loadDashboard(from data: Data) throws -> DashboardCache {
        try makeDecoder().decode(DashboardCache.self, from: data)
    }
}

public extension Bundle {
    static var emberGuideCore: Bundle {
        return Bundle.module
    }
}
