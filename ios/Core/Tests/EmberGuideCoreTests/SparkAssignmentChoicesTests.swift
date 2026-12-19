import XCTest
@testable import EmberGuideCore
final class SparkAssignmentChoicesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkAssignmentChoices.ids(rows:[(1,false,"open",nil,false),(2,false,"open",0,false),(3,true,"open",nil,false)]),[1,3])
        XCTAssertEqual(SparkAssignmentChoices.ids(rows:[]),[])
    }
    func testEdgeCase() {
    let rows: [(Int, Bool, String, Double?, Bool)] = [
        (7, false, "unsubmitted", nil, false),
        (8, false, "graded", 91.0, false),
        (9, false, "unsubmitted", nil, true),
        (10, true, "unsubmitted", nil, false),
        (11, false, "graded", 0.0, false)
    ]
    XCTAssertEqual(SparkAssignmentChoices.ids(rows: rows), [7,10])
    XCTAssertEqual(SparkAssignmentChoices.ids(rows: [(12, false, "unsubmitted", 0.0, false)]), [])
}
}
