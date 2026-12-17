import XCTest
@testable import EmberGuideCore
final class ParitySparkModelChoiceTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkModelChoice.index([("loaded", -10), ("loaded", -3)]), 1) }
    func testBoundary1() { XCTAssertEqual(SparkModelChoice.index([("other", 5), ("ready", 10), ("ready", 10)]), 1) }
}
