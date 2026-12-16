import XCTest
@testable import EmberGuideCore
final class ParitySparkInstructionReferenceTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkInstructionReference.suffix(course:"c", id:"7", shown:[], block:"block"), "block") }
    func testBoundary1() { XCTAssertEqual(SparkInstructionReference.suffix(course:"c", id:"7", shown:["z:7", "a:7", "c:7"], block:"block"), "\n  Instructions: listed under This week in class.") }
}
