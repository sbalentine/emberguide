import XCTest
@testable import EmberGuideCore
final class ParityJournalDetailsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(JournalDetails.merge(base:["type":"","course_id":"7"], changes:["type":nil]), ["course_id":"7"]) }
    func testBoundary1() { XCTAssertEqual(JournalDetails.merge(base:["type":"submission","course_name":""], changes:["assignment_id":""]), ["type":"submission","course_name":"","assignment_id":""]) }
}
