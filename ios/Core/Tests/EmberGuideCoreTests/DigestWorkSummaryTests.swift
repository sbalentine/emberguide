import XCTest
@testable import EmberGuideCore
final class DigestWorkSummaryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestWorkSummary.line(name:"Art",course:"A",date:nil,time:nil,url:nil),"Art - A - No due date")
        XCTAssertEqual(DigestWorkSummary.line(name:"Lab",course:"Bio",date:"Fri",time:"3 PM",url:"u"),"Lab - Bio - Fri at 3 PM\n  u")
    }
    func testEdgeCase() {
        let result = DigestWorkSummary.line(name: "Quiz", course: "Chem", date: "Tue", time: nil, url: "http://x")
        let parts = result.components(separatedBy: "\n")
        XCTAssertEqual(parts.count, 2)
        XCTAssertEqual(parts[1], "  http://x")
    }
}
