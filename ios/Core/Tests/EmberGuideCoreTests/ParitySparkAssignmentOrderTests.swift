import XCTest
@testable import EmberGuideCore
final class ParitySparkAssignmentOrderTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkAssignmentOrder.indices(rows:[]), []) }
    func testBoundary1() { XCTAssertEqual(SparkAssignmentOrder.indices(rows:[(3, "b"), (3, "B"), (nil, "a")]), [1, 0, 2]) }
}
