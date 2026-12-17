import XCTest
@testable import EmberGuideCore
final class ScheduledPreferenceFlagsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ScheduledPreferenceFlags.flags(query:[:]),["backup_daily_enabled":false,"digest_daily_enabled":false,"digest_spark_overview":false])
        XCTAssertEqual(ScheduledPreferenceFlags.flags(query:["backup_daily_enabled":"true","digest_daily_enabled":"1","digest_spark_overview":"true"]),["backup_daily_enabled":true,"digest_daily_enabled":false,"digest_spark_overview":true])
    }
    func testEdgeCase() {
    let result = ScheduledPreferenceFlags.flags(query: [
        "backup_daily_enabled": "True",
        "digest_daily_enabled": "1",
        "digest_spark_overview": "true "
    ])
    XCTAssertEqual(result, ["backup_daily_enabled": false, "digest_daily_enabled": false, "digest_spark_overview": false])
    XCTAssertEqual(result.keys.sorted(), ["backup_daily_enabled", "digest_daily_enabled", "digest_spark_overview"])
}
}
