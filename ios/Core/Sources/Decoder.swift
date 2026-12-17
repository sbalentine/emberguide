import Foundation

public enum DashboardDecoder {
    public static func decode(data: Data) throws -> DashboardCache {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode(DashboardCache.self, from: data)
    }
}
