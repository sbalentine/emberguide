import XCTest
@testable import EmberGuideCore
final class ParitySparkGradeLineTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkGradeLine.line(course:"Art", value:79.5, letter:"C+", count:0, notice:nil), "- Art: 80% (C+), 0 graded") }
    func testBoundary1() { XCTAssertEqual(SparkGradeLine.line(course:"Chem", value:59.5, letter:"F", count:7, notice:"Late"), "- Chem: 60% (F), 7 graded. Late") }
}
