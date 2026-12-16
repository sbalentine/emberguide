import XCTest
@testable import EmberGuideCore
final class ParityWeightedGradeTimelineTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeightedGradeTimeline.series(rows:[("a",2,3),("b",1,3)],weights:["a":60,"b":40]), [66.7, 53.3]) }
    func testBoundary1() { XCTAssertEqual(WeightedGradeTimeline.series(rows:[("m",2,0),("n",1,4),("m",3,4)],weights:["m":25,"n":75]), [nil, 25.0, 50.0]) }
}
