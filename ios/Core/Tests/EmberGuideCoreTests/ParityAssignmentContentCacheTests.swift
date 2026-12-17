import XCTest
@testable import EmberGuideCore
final class ParityAssignmentContentCacheTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(AssignmentContentCache.reuse(hasContent:true, previous:"", current:""), true) }
    func testBoundary1() { XCTAssertEqual(AssignmentContentCache.reuse(hasContent:false, previous:nil, current:nil), false) }
}
