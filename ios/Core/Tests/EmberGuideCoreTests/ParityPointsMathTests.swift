import XCTest
@testable import EmberGuideCore
final class ParityPointsMathTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(PointsMath.percent(2.0, 7.0), 28.6) }
    func testBoundary1() { XCTAssertNil(PointsMath.percent(0.0, 0.0)) }
}
