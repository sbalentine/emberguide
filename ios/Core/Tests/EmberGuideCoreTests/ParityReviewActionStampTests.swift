import XCTest
@testable import EmberGuideCore
final class ParityReviewActionStampTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewActionStamp.stamp(reviewed:true, prior:"", now:"2024-02-29T23:59:59Z"), "") }
    func testBoundary1() { XCTAssertNil(ReviewActionStamp.stamp(reviewed:false, prior:nil, now:"2024-12-31T23:59:59Z")) }
}
