import XCTest
@testable import EmberGuideCore
final class DailyOverviewFailureTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DailyOverviewFailure.message(error:"offline"),"Spark couldn't prepare today's overview. Reason: offline The normal saved school details are included below.")
        XCTAssertEqual(DailyOverviewFailure.message(error:nil),"Today's Spark overview is not ready. The normal saved school details are included below.")
    }
    func testEdgeCase() {
    XCTAssertEqual(DailyOverviewFailure.message(error: "cache miss"), "Spark couldn't prepare today's overview. Reason: cache miss The normal saved school details are included below.")
}
}
