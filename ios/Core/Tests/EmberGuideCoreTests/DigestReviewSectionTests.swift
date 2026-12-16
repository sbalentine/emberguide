import XCTest
@testable import EmberGuideCore
final class DigestReviewSectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestReviewSection.lines(rows:[]),["","UNREVIEWED GRADES","No unreviewed grades below 70%."])
        XCTAssertEqual(DigestReviewSection.lines(rows:[("A","url")]),["","UNREVIEWED GRADES","Grades below 70% stay on this list until reviewed on the EmberGuide dashboard.","A","  url"])
    }
    func testEdgeCase() {
    let result = DigestReviewSection.lines(rows: [("B", nil)])
    XCTAssertEqual(result, ["", "UNREVIEWED GRADES", "Grades below 70% stay on this list until reviewed on the EmberGuide dashboard.", "B"])
}
}
