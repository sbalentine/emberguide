import XCTest
@testable import EmberGuideCore
final class ParityWeightedSeriesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeightedSeries.values([("A",1,6),("B",5,8),("A",3,6)],weights:["A":40,"B":60]), [16.7, 44.2, 50.8]) }
    func testBoundary1() { XCTAssertEqual(WeightedSeries.values([("A",5,10),("B",3,6)],weights:[:]), []) }
}
