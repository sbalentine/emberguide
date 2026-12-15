import XCTest
@testable import EmberGuideCore
final class ClosureLabelsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ClosureLabels.clean(["d":" Hi "],overrides:["d":"no_school"]),["d":"Hi"])
        XCTAssertNil(ClosureLabels.clean(["d":"A|B"],overrides:["d":"no_school"]))
        XCTAssertNil(ClosureLabels.clean(["d":"Test"],overrides:["d":"school"]))
    }
    func testEdgeCase() {
    XCTAssertNil(ClosureLabels.clean(["d": "a\nb"], overrides: ["d": "no_school"]))
}
}
