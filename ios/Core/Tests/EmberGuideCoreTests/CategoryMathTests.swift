import XCTest
@testable import EmberGuideCore
final class CategoryMathTests: XCTestCase {
    func testContract() {
        XCTAssertNil(CategoryMath.percent([(1,0,20),(3,4,0)]))
        XCTAssertEqual(CategoryMath.percent([(8,10,60),(10,10,20),(0,0,20)]),85)
        XCTAssertEqual(CategoryMath.percent([(1,3,50)]),33.3)
    }
    func testEdgeCase() {
    let empty: [(earned: Double, possible: Double, weight: Double)] = []
    XCTAssertNil(CategoryMath.percent(empty))

    let zeroWeighted: [(earned: Double, possible: Double, weight: Double)] = [(earned: 9, possible: 10, weight: 0)]
    XCTAssertNil(CategoryMath.percent(zeroWeighted))

    let single = CategoryMath.percent([(earned: 5, possible: 10, weight: 1)])
    XCTAssertEqual(single, 50.0)

    let mixed = CategoryMath.percent([(earned: 8, possible: 10, weight: 60), (earned: 10, possible: 10, weight: 20)])
    XCTAssertEqual(mixed, 85.0)
}
}
