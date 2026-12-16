import XCTest
@testable import EmberGuideCore
final class WeightedGradeTimelineTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeightedGradeTimeline.series(rows:[("a",8,10),("b",3,5),("a",0,10)],weights:["a":60,"b":40]),[80,72,48])
        XCTAssertEqual(WeightedGradeTimeline.series(rows:[("x",1,2)],weights:[:]),[nil])
    }
    func testEdgeCase() {
        let values = WeightedGradeTimeline.series(rows: [("a", 5, 10)], weights: ["a": 0, "b": 100])
        XCTAssertEqual(values.count, 1)
        XCTAssertNil(values[0])
    }
}
