import XCTest
@testable import EmberGuideCore
final class CalendarTextFieldsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarTextFields.fields(values:["SUMMARY":"Fair","LOCATION":"Gym"]),["title":"Fair","location":"Gym","description":""])
        XCTAssertEqual(CalendarTextFields.fields(values:[:]),["title":"","location":"","description":""])
    }
    func testEdgeCase() {
    let result = CalendarTextFields.fields(values: ["SUMMARY": "Team sync", "DESCRIPTION": "Weekly"])
    XCTAssertEqual(result, ["title": "Team sync", "description": "Weekly", "location": ""])
    XCTAssertEqual(result.keys.sorted(), ["description", "location", "title"])
}
}
