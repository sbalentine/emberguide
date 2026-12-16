import XCTest
@testable import EmberGuideCore
final class ParityRecurrenceFieldsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(RecurrenceFields.parse(rule:"FREQ=WEEKLY;COUNT="), ["FREQ":"WEEKLY","COUNT":""]) }
    func testBoundary1() { XCTAssertEqual(RecurrenceFields.parse(rule:"freq=daily;FREQ=WEEKLY"), ["freq":"daily","FREQ":"WEEKLY"]) }
}
