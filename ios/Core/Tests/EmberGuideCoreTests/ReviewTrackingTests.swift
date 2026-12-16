import XCTest
@testable import EmberGuideCore
final class ReviewTrackingTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewTracking.indices(rows:[(true,false),(false,false),(false,true)]),[0,2])
        XCTAssertEqual(ReviewTracking.indices(rows:[]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(ReviewTracking.indices(rows: [(true, true), (false, false), (true, false)]), [0, 2])
}
}
