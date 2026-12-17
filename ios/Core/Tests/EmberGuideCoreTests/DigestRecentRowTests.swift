import XCTest
@testable import EmberGuideCore
final class DigestRecentRowTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestRecentRow.line(title:"Lab",course:"Bio",score:"3",possible:"4",date:"May 1",url:nil),"Lab - Bio: 3/4 (May 1)")
        XCTAssertEqual(DigestRecentRow.line(title:"X",course:"Y",score:"0",possible:"2",date:"D",url:"L"),"X - Y: 0/2 (D)\n  L")
    }
    func testEdgeCase() {
    XCTAssertEqual(DigestRecentRow.line(title: "Quiz", course: "Math", score: "5", possible: "5", date: "Jan 1", url: "http://x"), "Quiz - Math: 5/5 (Jan 1)\n  http://x")
}
}
