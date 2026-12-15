import XCTest
@testable import EmberGuideCore
final class SchoolClosuresTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SchoolClosures.matches("No-school today"),true)
        XCTAssertEqual(SchoolClosures.matches("School reopens"),false)
        XCTAssertEqual(SchoolClosures.matches("Teacher Work Day"),true)
        XCTAssertEqual(SchoolClosures.matches("Labor Day (Observed)"),true)
        XCTAssertEqual(SchoolClosures.matches("Holiday Concert"),false)
    }
    func testEdgeCase() {
        XCTAssertTrue(SchoolClosures.matches("WINTER BREAK"))
    }
}
