import XCTest
@testable import EmberGuideCore
final class ParityWeightedCoursePreviewTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeightedCoursePreview.percent(rows:[("a",1,3),("b",1,7)], weights:["a":10,"b":90]), 16.2) }
    func testBoundary1() { XCTAssertEqual(WeightedCoursePreview.percent(rows:[("a",2,5),("z",7,7)], weights:["a":100]), 40.0) }
}
