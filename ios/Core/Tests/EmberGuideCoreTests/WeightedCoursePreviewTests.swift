import XCTest
@testable import EmberGuideCore
final class WeightedCoursePreviewTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeightedCoursePreview.percent(rows:[("a",10,10),("a",0,30),("b",9,10),(nil,0,50)],weights:["a":60,"b":40]),51.0)
        XCTAssertEqual(WeightedCoursePreview.percent(rows:[("x",1,3)],weights:["x":30,"y":70]),33.3)
        XCTAssertNil(WeightedCoursePreview.percent(rows:[],weights:["a":100]))
    }
    func testEdgeCase() {
    let result = WeightedCoursePreview.percent(rows: [("a", 5, 0), ("b", 8, 10)], weights: ["a": 50, "b": 50])
    XCTAssertEqual(result, 80.0)
}
}
