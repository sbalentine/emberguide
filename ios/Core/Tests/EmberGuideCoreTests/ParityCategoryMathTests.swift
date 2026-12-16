import XCTest
@testable import EmberGuideCore
final class ParityCategoryMathTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CategoryMath.percent([(earned: 2, possible: 4, weight: 1), (earned: 3, possible: 5, weight: 2)]), 56.7) }
    func testBoundary1() { XCTAssertEqual(CategoryMath.percent([(earned: 9, possible: 10, weight: 3), (earned: 2, possible: 5, weight: 1)]), 77.5) }
}
