import XCTest
@testable import EmberGuideCore
final class GradeChoicesTests: XCTestCase {
    func testContract() {
        XCTAssertTrue(GradeChoices.valid(["a":"homework"],ids:["a"],categories:["homework"]))
        XCTAssertFalse(GradeChoices.valid(["a":"fake"],ids:["a"],categories:["homework"]))
        XCTAssertFalse(GradeChoices.valid(["a":"x"],ids:["a","a"],categories:["x"]))
    }
    func testEdgeCase() {
    XCTAssertFalse(GradeChoices.valid(["b": "homework"], ids: ["a"], categories: ["homework"]))
    XCTAssertTrue(GradeChoices.valid([:], ids: [], categories: []))
}
}
