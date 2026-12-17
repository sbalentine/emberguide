import XCTest
@testable import EmberGuideCore
final class ParityGradingModeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradingMode.resolve(["1":"weighted"], course:"2"), "points") }
    func testBoundary1() { XCTAssertNil(GradingMode.resolve(["8":"WEIGHTED"], course:"8")) }
}
