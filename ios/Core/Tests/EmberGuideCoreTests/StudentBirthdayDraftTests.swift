import XCTest
@testable import EmberGuideCore
final class StudentBirthdayDraftTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(StudentBirthdayDraft.parse(month:"02",day:"29"),[2,29])
        XCTAssertEqual(StudentBirthdayDraft.parse(month:"",day:""),[])
        XCTAssertNil(StudentBirthdayDraft.parse(month:"04",day:"31"))
    }
    func testEdgeCase() {
    XCTAssertEqual(StudentBirthdayDraft.parse(month:" 2 ", day:" 29 "), [2, 29])
    XCTAssertEqual(StudentBirthdayDraft.parse(month:"12", day:"31"), [12, 31])
    XCTAssertNil(StudentBirthdayDraft.parse(month:"02", day:"0"))
    XCTAssertNil(StudentBirthdayDraft.parse(month:"13", day:"1"))
    XCTAssertNil(StudentBirthdayDraft.parse(month:"02", day:"30"))
    XCTAssertNil(StudentBirthdayDraft.parse(month:"two", day:"1"))
}
}
