import XCTest
@testable import EmberGuideCore
final class ParityClassVisibilityCountTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ClassVisibilityCount.hiddenCount(active:[1,2,3], hidden:[]), 0) }
    func testBoundary1() { XCTAssertEqual(ClassVisibilityCount.hiddenCount(active:[-1,0,-1,3], hidden:[-1,0,0]), 2) }
}
