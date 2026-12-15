import XCTest
@testable import EmberGuideCore
final class GradeNumberTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeNumber.text(nil),"-")
        XCTAssertEqual(GradeNumber.text(3.0),"3")
        XCTAssertEqual(GradeNumber.text(2.99),"3.0")
        XCTAssertEqual(GradeNumber.text(1.25),"1.3")
    }
    func testEdgeCase() {
    XCTAssertEqual(GradeNumber.text(0.0), "0")
    XCTAssertEqual(GradeNumber.text(-3.0), "-3")
}
}
