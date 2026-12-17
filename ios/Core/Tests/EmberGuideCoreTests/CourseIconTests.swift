import XCTest
@testable import EmberGuideCore
final class CourseIconTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CourseIcon.symbol("ELA 8"),"📚")
        XCTAssertEqual(CourseIcon.symbol("Biology"),"🧪")
        XCTAssertEqual(CourseIcon.symbol("Unknown"),"🎓")
        XCTAssertEqual(CourseIcon.symbol("PE"),"🏃")
    }
    func testEdgeCase() {
    XCTAssertEqual(CourseIcon.symbol("Social Studies 9"), "🌎")
    XCTAssertEqual(CourseIcon.symbol("Calculus"), "➗")
    XCTAssertEqual(CourseIcon.symbol("Choir"), "🎵")
    XCTAssertEqual(CourseIcon.symbol("Art"), "🎨")
    XCTAssertEqual(CourseIcon.symbol("Class"), "🎓")
    XCTAssertNotEqual(CourseIcon.symbol("SS"), CourseIcon.symbol("Science"))
}
}
