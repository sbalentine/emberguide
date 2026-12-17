import XCTest
@testable import EmberGuideCore
final class ParitySparkTurnLocatorTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkTurnLocator.index(ids:["a","b","c"],target:"c"), 2) }
    func testBoundary1() { XCTAssertEqual(SparkTurnLocator.index(ids:["a","a","b"],target:"a"), 0) }
}
