import XCTest
@testable import EmberGuideCore
final class SparkHistoryQueryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkHistoryQuery.ids(rows:[("a","Math",3),("b","Math lab",5)],query:" MATH "),["b","a"])
        XCTAssertEqual(SparkHistoryQuery.ids(rows:[],query:""),[])
    }
    func testEdgeCase() {
    let rows: [(String, String, Int)] = [("x", "Alpha", 1), ("y", "Alpha", 1)]
    XCTAssertEqual(SparkHistoryQuery.ids(rows: rows, query: "alpha"), ["x", "y"])
}
}
