import XCTest
@testable import EmberGuideCore
final class GradeCategoryRatiosTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeCategoryRatios.values(rows:[(5,4,20),(1,0,10),(2,3,0)]),[1.25,nil,nil])
        XCTAssertEqual(GradeCategoryRatios.values(rows:[]),[])
    }
    func testEdgeCase() {
    let expected: [Double?] = [0.0, nil]
    XCTAssertEqual(GradeCategoryRatios.values(rows: [(0, 8, 15), (7, 0, 5)]), expected)
}
}
