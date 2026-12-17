import XCTest
@testable import EmberGuideCore
final class ParityDigestAssignmentSummaryTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestAssignmentSummary.line(title:"Homework", course:"CS101", date:nil, time:"5 PM", url:nil), "Homework - CS101 - No due date") }
    func testBoundary1() { XCTAssertEqual(DigestAssignmentSummary.line(title:"Quiz 1", course:"MA2", date:"Dec 25", time:"12:00 AM", url:""), "Quiz 1 - MA2 - Dec 25 at 12:00 AM\n  ") }
}
