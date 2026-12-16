import XCTest
@testable import EmberGuideCore

final class SparkInstructionLinesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkInstructionLines.normalize(text:"## Work\n [Image] \n Read   it "),"Work:\nRead it")
        XCTAssertEqual(SparkInstructionLines.normalize(text:"  \n[Image]"),"")
    }
    func testEdgeCase() {
        XCTAssertEqual(SparkInstructionLines.normalize(text:"###Intro\r\nA\t B\n[Image: Map]"), "Intro:\nA B\n[Image: Map]")
    }
}
