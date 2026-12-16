import XCTest
@testable import EmberGuideCore
final class StudentBirthdayRecordTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(StudentBirthdayRecord.valid(record:["birthday_month":2,"birthday_day":29]),true)
        XCTAssertEqual(StudentBirthdayRecord.valid(record:["birthday_month":nil]),false)
        XCTAssertEqual(StudentBirthdayRecord.valid(record:["birthday_month":nil,"birthday_day":nil]),true)
    }
    func testEdgeCase() {
    XCTAssertEqual(StudentBirthdayRecord.valid(record: ["birthday_month": 2, "birthday_day": 30]), false)
    XCTAssertEqual(StudentBirthdayRecord.valid(record: ["birthday_month": 13, "birthday_day": 1]), false)
    XCTAssertEqual(StudentBirthdayRecord.valid(record: ["birthday_month": 12, "birthday_day": 31]), true)
}
}
