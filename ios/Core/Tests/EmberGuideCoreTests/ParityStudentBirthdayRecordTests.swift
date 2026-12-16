import XCTest
@testable import EmberGuideCore
final class ParityStudentBirthdayRecordTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(StudentBirthdayRecord.valid(record:["birthday_month":4, "birthday_day":31]), false) }
    func testBoundary1() { XCTAssertEqual(StudentBirthdayRecord.valid(record:["birthday_month":1, "birthday_day":1, "birthday_year":2000]), false) }
}
