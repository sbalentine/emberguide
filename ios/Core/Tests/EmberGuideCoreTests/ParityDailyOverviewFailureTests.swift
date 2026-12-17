import XCTest
@testable import EmberGuideCore
final class ParityDailyOverviewFailureTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DailyOverviewFailure.message(error:""), "Spark couldn't prepare today's overview. Reason:  The normal saved school details are included below.") }
    func testBoundary1() { XCTAssertEqual(DailyOverviewFailure.message(error:"503 Service Unavailable"), "Spark couldn't prepare today's overview. Reason: 503 Service Unavailable The normal saved school details are included below.") }
}
