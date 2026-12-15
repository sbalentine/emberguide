import XCTest
@testable import EmberGuideCore
final class AssignmentContentCacheTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(AssignmentContentCache.reuse(hasContent:true,previous:nil,current:nil),true)
        XCTAssertEqual(AssignmentContentCache.reuse(hasContent:false,previous:"x",current:"x"),false)
        XCTAssertEqual(AssignmentContentCache.reuse(hasContent:true,previous:"x",current:"y"),false)
    }
    func testEdgeCase() {
    XCTAssertEqual(AssignmentContentCache.reuse(hasContent: true, previous: nil, current: nil), true)
    XCTAssertEqual(AssignmentContentCache.reuse(hasContent: false, previous: "x", current: "x"), false)
    XCTAssertEqual(AssignmentContentCache.reuse(hasContent: true, previous: "x", current: "y"), false)
    XCTAssertEqual(AssignmentContentCache.reuse(hasContent: true, previous: "x", current: "x"), true)
}
}
