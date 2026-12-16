import XCTest
@testable import EmberGuideCore
final class ParityInstructionLinkTitlesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(InstructionLinkTitles.labels(links:[("b","Beta"),("c","Gamma"),("d","Delta")],pages:["b":"Bravo","d":"Delta"]), ["Bravo (show saved page)","Gamma","Delta (show saved page)"]) }
    func testBoundary1() { XCTAssertEqual(InstructionLinkTitles.labels(links:[("u","Under"),("v","View")],pages:["v":"Viewing"]), ["Under","Viewing (show saved page)"]) }
}
