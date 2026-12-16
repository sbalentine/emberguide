import XCTest
@testable import EmberGuideCore
final class ParityLinkedPageVisibilityTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(LinkedPageVisibility.allowed(locked:true, published:false), false) }
    func testBoundary1() { XCTAssertEqual(LinkedPageVisibility.allowed(locked:false, published:nil), true) }
}
