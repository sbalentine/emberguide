import XCTest
@testable import EmberGuideCore
final class ParitySparkModuleIndentTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkModuleIndent.line(depth:1, title:"A", details:"B C"), "  - A (B C)") }
    func testBoundary1() { XCTAssertEqual(SparkModuleIndent.line(depth:2, title:"Unit", details:""), "    - Unit ()") }
}
