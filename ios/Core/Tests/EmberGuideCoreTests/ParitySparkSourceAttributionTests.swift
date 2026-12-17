import XCTest
@testable import EmberGuideCore
final class ParitySparkSourceAttributionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkSourceAttribution.links(rows:[]), []) }
    func testBoundary1() { XCTAssertEqual(SparkSourceAttribution.links(rows:[["url":"u","id":"9"]],), [["id":"9","url":"u"]]) }
}
