import XCTest
@testable import EmberGuideCore
final class ParityClassVisibilityChangeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ClassVisibilityChange.updated(hidden:[6,6,2], course:6, hide:false), [2]) }
    func testBoundary1() { XCTAssertEqual(ClassVisibilityChange.updated(hidden:[0], course:0, hide:true), [0]) }
}
