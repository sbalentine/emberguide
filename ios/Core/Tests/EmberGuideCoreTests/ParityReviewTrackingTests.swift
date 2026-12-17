import XCTest
@testable import EmberGuideCore
final class ParityReviewTrackingTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewTracking.indices(rows: [(false,true),(true,false)]), [0,1]) }
    func testBoundary1() { XCTAssertEqual(ReviewTracking.indices(rows: [(false,false)]), []) }
}
