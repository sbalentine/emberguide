import XCTest
@testable import EmberGuideCore
final class DigestReviewLineTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestReviewLine.line(name:"Test",course:"Art",score:"4",points:"10",label:"40%"),"Test - Art: 4/10 (40%) - Needs review")
        XCTAssertEqual(DigestReviewLine.line(name:"Q",course:"X",score:"0",points:"1",label:"0%"),"Q - X: 0/1 (0%) - Needs review")
    }
    func testEdgeCase() {
    XCTAssertEqual(DigestReviewLine.line(name: "A", course: "B", score: "5", points: "5", label: "100%"), "A - B: 5/5 (100%) - Needs review")
}
}
