import XCTest
@testable import EmberGuideCore
final class ParitySparkInstructionLinesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkInstructionLines.normalize(text:"Step one\n \t \nStep two"), "Step one\nStep two") }
    func testBoundary1() { XCTAssertEqual(SparkInstructionLines.normalize(text:"#  \n##  Setup  "), "#\nSetup:") }
}
