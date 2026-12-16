import XCTest
@testable import EmberGuideCore
final class ParityGradeChoicesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeChoices.valid(["a":"homework","b":"quiz"], ids: ["b","a"], categories: ["homework","quiz"]), true) }
    func testBoundary1() { XCTAssertEqual(GradeChoices.valid([:], ids: ["a"], categories: ["homework"]), false) }
}
