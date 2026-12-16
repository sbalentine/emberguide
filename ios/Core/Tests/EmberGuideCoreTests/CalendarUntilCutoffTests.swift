import XCTest
@testable import EmberGuideCore
final class CalendarUntilCutoffTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarUntilCutoff.days(candidates:[2,3,4],until:3,countProvided:false),[2,3])
        XCTAssertEqual(CalendarUntilCutoff.days(candidates:[2,3],until:nil,countProvided:false),[2])
        XCTAssertEqual(CalendarUntilCutoff.days(candidates:[1,2],until:nil,countProvided:true),[1,2])
    }
    func testEdgeCase() {
    XCTAssertEqual(CalendarUntilCutoff.days(candidates: [4, 5], until: 3, countProvided: false), [])
}
}
