import XCTest
@testable import EmberGuideCore
final class ParityStudentBirthdayDraftTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(StudentBirthdayDraft.parse(month:"02", day:"28"), [2, 28]) }
    func testBoundary1() { XCTAssertNil(StudentBirthdayDraft.parse(month:"0", day:"29")) }
}
