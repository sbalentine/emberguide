import XCTest
@testable import EmberGuideCore
final class DigestAssignmentSummaryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestAssignmentSummary.line(title:"Lab",course:"Bio",date:nil,time:"",url:nil),"Lab - Bio - No due date")
        XCTAssertEqual(DigestAssignmentSummary.line(title:"Art",course:"A",date:"Today",time:"2 PM",url:"link"),"Art - A - Today at 2 PM\n  link")
    }
    func testEdgeCase() {
    XCTAssertEqual(
        DigestAssignmentSummary.line(title: "Math", course: "M1", date: "Tomorrow", time: "9 AM", url: "https://example.com"),
        "Math - M1 - Tomorrow at 9 AM\n  https://example.com"
    )
}
}
