import XCTest
@testable import EmberGuideCore
final class InstructionLinkTitlesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(InstructionLinkTitles.labels(links:[("x","X"),("a","A")],pages:["x":"Lesson"]),["Lesson (show saved page)","A"])
        XCTAssertEqual(InstructionLinkTitles.labels(links:[],pages:[:]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(InstructionLinkTitles.labels(links: [("a", "Alpha")], pages: [:]), ["Alpha"])
}
}
