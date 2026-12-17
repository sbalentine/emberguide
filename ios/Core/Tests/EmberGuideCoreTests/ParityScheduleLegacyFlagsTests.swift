import XCTest
@testable import EmberGuideCore
final class ParityScheduleLegacyFlagsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ScheduleLegacyFlags.flags([:]), [false, false, false]) }
    func testBoundary1() { XCTAssertEqual(ScheduleLegacyFlags.flags(["daily_enabled": false, "backup_daily_enabled": true]), [true, false, false]) }
}
