import XCTest
@testable import EmberGuideCore
final class ParitySparkSourceLimitsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkSourceLimits.valid(sources:[],maxCount:0,maxText:3), true) }
    func testBoundary1() { XCTAssertEqual(SparkSourceLimits.valid(sources:[(-1,"a")],maxCount:1,maxText:3), false) }
}
