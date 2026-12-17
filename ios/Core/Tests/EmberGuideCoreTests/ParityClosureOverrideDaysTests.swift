import XCTest
@testable import EmberGuideCore
final class ParityClosureOverrideDaysTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ClosureOverrideDays.days(overrides:["2026-07-04":"holiday","2026-07-03":"no_school"]), ["2026-07-03"]) }
    func testBoundary1() { XCTAssertEqual(ClosureOverrideDays.days(overrides:["2026-12-25":"NO_SCHOOL","2026-12-24":"no_school"]), ["2026-12-24"]) }
}
