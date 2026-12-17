import XCTest
@testable import EmberGuideCore
final class ParityScheduledPreferenceFlagsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ScheduledPreferenceFlags.flags(query:["backup_daily_enabled":" true","digest_daily_enabled":"true","digest_spark_overview":""]), ["backup_daily_enabled":false,"digest_daily_enabled":true,"digest_spark_overview":false]) }
    func testBoundary1() { XCTAssertEqual(ScheduledPreferenceFlags.flags(query:["backup_daily_enabled":"yes","digest_daily_enabled":"on","digest_spark_overview":"no"]), ["backup_daily_enabled":false,"digest_daily_enabled":false,"digest_spark_overview":false]) }
}
