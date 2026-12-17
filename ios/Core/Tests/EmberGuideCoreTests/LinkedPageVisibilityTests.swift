import XCTest
@testable import EmberGuideCore
final class LinkedPageVisibilityTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(LinkedPageVisibility.allowed(locked:nil,published:nil),true)
        XCTAssertEqual(LinkedPageVisibility.allowed(locked:true,published:true),false)
        XCTAssertEqual(LinkedPageVisibility.allowed(locked:false,published:false),false)
    }
    func testEdgeCase() {
        XCTAssertFalse(LinkedPageVisibility.allowed(locked: true, published: nil))
        XCTAssertFalse(LinkedPageVisibility.allowed(locked: nil, published: false))
        XCTAssertTrue(LinkedPageVisibility.allowed(locked: false, published: true))
    }
}
