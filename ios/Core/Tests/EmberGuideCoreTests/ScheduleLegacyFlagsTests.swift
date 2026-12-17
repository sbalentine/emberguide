import XCTest
@testable import EmberGuideCore
final class ScheduleLegacyFlagsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ScheduleLegacyFlags.flags(["daily_enabled":true,"digest_spark_overview":true]),[true,false,true])
        XCTAssertEqual(ScheduleLegacyFlags.flags(["daily_enabled":true,"backup_daily_enabled":false]),[false,false,false])
    }
    func testEdgeCase() {
    let result = ScheduleLegacyFlags.flags(["digest_daily_enabled": true, "digest_spark_overview": false])
    XCTAssertEqual(result, [false, true, false])
}
}
