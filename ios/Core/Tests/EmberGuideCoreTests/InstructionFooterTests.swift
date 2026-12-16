import XCTest
@testable import EmberGuideCore
final class InstructionFooterTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(InstructionFooter.labels(hasURL:true,date:"Today",time:"1 PM"),["Open in Canvas","Saved Today · 1 PM"])
        XCTAssertEqual(InstructionFooter.labels(hasURL:false,date:nil,time:nil),[])
        XCTAssertEqual(InstructionFooter.labels(hasURL:false,date:"Mon",time:"9 AM"),["Saved Mon · 9 AM"])
    }
    func testEdgeCase() {
    XCTAssertEqual(InstructionFooter.labels(hasURL: true, date: nil, time: "9 AM"), ["Open in Canvas"])
    XCTAssertEqual(InstructionFooter.labels(hasURL: false, date: "Mon", time: nil), [])
}
}
