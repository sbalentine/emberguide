import XCTest
@testable import EmberGuideCore
final class ReviewActionStampTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewActionStamp.stamp(reviewed:true,prior:"a",now:"b"),"a")
        XCTAssertNil(ReviewActionStamp.stamp(reviewed:false,prior:"a",now:"b"))
        XCTAssertEqual(ReviewActionStamp.stamp(reviewed:true,prior:nil,now:"b"),"b")
    }
    func testEdgeCase() {
    let first = ReviewActionStamp.stamp(reviewed: true, prior: nil, now: "2024-01-01T00:00:00Z")
    let second = ReviewActionStamp.stamp(reviewed: true, prior: first, now: "2024-06-01T00:00:00Z")
    XCTAssertEqual(second, "2024-01-01T00:00:00Z")
}
}
