import XCTest
@testable import EmberGuideCore
final class ParityCalendarTextFieldsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarTextFields.fields(values:["summary":"lower","SUMMARY":"Upper"]), ["title":"Upper","description":"","location":""]) }
    func testBoundary1() { XCTAssertEqual(CalendarTextFields.fields(values:["DESCRIPTION":"Plan","LOCATION":""]), ["title":"","description":"Plan","location":""]) }
}
