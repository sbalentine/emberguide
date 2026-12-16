import XCTest
@testable import EmberGuideCore
final class DigestCurrentSectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestCurrentSection.lines(rows:[]),["CURRENT GRADES","No graded assignments yet."])
        XCTAssertEqual(DigestCurrentSection.lines(rows:["x","y"]),["CURRENT GRADES","x","y"])
    }
    func testEdgeCase() {
    let single = DigestCurrentSection.lines(rows: ["Algebra: 88% (B)"])
    XCTAssertEqual(single, ["CURRENT GRADES", "Algebra: 88% (B)"])
    let empty = DigestCurrentSection.lines(rows: [])
    XCTAssertEqual(empty.count, 2)
    XCTAssertEqual(empty[1], "No graded assignments yet.")
}
}
