import XCTest
@testable import EmberGuideCore
final class AssignmentFormUpdatesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(AssignmentFormUpdates.extract(["f":"", "unused":"2"],fields:["canvas-1":"f","canvas-2":"g"]),["canvas-1":""])
        XCTAssertEqual(AssignmentFormUpdates.extract(["a":"x"],fields:["custom-7":"a"]),["custom-7":"x"])
    }
    func testEdgeCase() {
    let result = AssignmentFormUpdates.extract(["a": "x"], fields: ["k1": "a", "k2": "b"])
    XCTAssertEqual(result, ["k1": "x"])
}
}
