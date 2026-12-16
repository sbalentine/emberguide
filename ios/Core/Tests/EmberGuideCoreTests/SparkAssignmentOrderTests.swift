import XCTest
@testable import EmberGuideCore
final class SparkAssignmentOrderTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkAssignmentOrder.indices(rows:[(nil,"A"),(1,"Z"),(1,"A"),(0,"X")]),[3,2,1,0])
        XCTAssertEqual(SparkAssignmentOrder.indices(rows:[(nil,"B"),(nil,"A")]),[1,0])
    }
    func testEdgeCase() {
    let rows: [(Int?, String)] = [(2, "Same"), (2, "Same"), (1, "Zed")]
    XCTAssertEqual(SparkAssignmentOrder.indices(rows: rows), [2, 0, 1])
}
}
