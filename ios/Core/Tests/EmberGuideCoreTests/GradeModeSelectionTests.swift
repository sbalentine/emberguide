import XCTest
@testable import EmberGuideCore
final class GradeModeSelectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeModeSelection.mode(course:"abc",modes:[:]),"points")
        XCTAssertEqual(GradeModeSelection.mode(course:"1",modes:["1":"weighted"]),"weighted")
    }
    func testEdgeCase() {
    XCTAssertEqual(GradeModeSelection.mode(course: "abc", modes: [:]), "points")
    XCTAssertEqual(GradeModeSelection.mode(course: "1", modes: ["1": "weighted"]), "weighted")
    XCTAssertEqual(GradeModeSelection.mode(course: "2", modes: ["1": "weighted", "2": "letter"]), "letter")
}
}
