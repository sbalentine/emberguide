import XCTest
@testable import EmberGuideCore
final class ParityCalendarPropertyPairTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarPropertyPair.pair(line:"LOCATION:"), ["LOCATION",""]) }
    func testBoundary1() { XCTAssertNil(CalendarPropertyPair.pair(line:"ATTENDEE;CN=Teacher;ROLE=REQ-PARTICIPANT:mailto:teacher@example.com")) }
}
