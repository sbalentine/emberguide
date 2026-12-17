import XCTest
@testable import EmberGuideCore
final class ClassificationFailuresTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ClassificationFailures.summary(errors:[("1","A"),("2","B")]),"Course 1: A Course 2: B")
        XCTAssertNil(ClassificationFailures.summary(errors:[]))
    }
    func testEdgeCase() {
        let single = ClassificationFailures.summary(errors: [("42", "AI unavailable")])
        XCTAssertEqual(single, "Course 42: AI unavailable")
        let spaced = ClassificationFailures.summary(errors: [("9", "a b")])
        XCTAssertEqual(spaced, "Course 9: a b")
    }
}
