import XCTest
@testable import EmberGuideCore
final class WeightedSeriesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeightedSeries.values([("A",8,10),("X",1,10),("B",10,10),("A",10,10)],weights:["A":60,"B":40]),[80,88,94])
        XCTAssertEqual(WeightedSeries.values([("A",1,0)],weights:["A":100]),[])
    }
    func testEdgeCase() {
    let rows: [(category: String, earned: Double, possible: Double)] = [
        ("A", 8, 10),
        ("B", 3, 6),
        ("Z", 9, 9),
        ("A", 2, -4)
    ]
    XCTAssertEqual(WeightedSeries.values(rows, weights: ["A": 75, "B": 25]), [80, 72.5])
    XCTAssertEqual(
        WeightedSeries.values([("A", 1, 3), ("B", 2, 3)], weights: ["A": 1, "B": 2]),
        [33.3, 55.6]
    )
    XCTAssertTrue(WeightedSeries.values([("A", 4, 0)], weights: ["A": 10]).isEmpty)
}
}
