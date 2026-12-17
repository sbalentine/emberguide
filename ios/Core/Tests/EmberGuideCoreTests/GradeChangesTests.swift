import XCTest
@testable import EmberGuideCore
final class GradeChangesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeChanges.kind(previous:nil,current:0,initial:false),"grade_posted")
        XCTAssertEqual(GradeChanges.kind(previous:10,current:8,initial:false),"grade_changed")
        XCTAssertNil(GradeChanges.kind(previous:10,current:10,initial:false))
        XCTAssertNil(GradeChanges.kind(previous:nil,current:4,initial:true))
    }
    func testEdgeCase() {
        XCTAssertNil(GradeChanges.kind(previous: 9.0, current: nil, initial: false))
        XCTAssertEqual(GradeChanges.kind(previous: 0.0, current: -2.5, initial: false), "grade_changed")
        XCTAssertNil(GradeChanges.kind(previous: 0.0, current: 0.0, initial: true))
    }
}
