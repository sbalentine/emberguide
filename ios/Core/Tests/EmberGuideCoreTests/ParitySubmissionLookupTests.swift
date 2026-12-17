import XCTest
@testable import EmberGuideCore
final class ParitySubmissionLookupTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SubmissionLookup.value(data: ["unit-3": ["quiz-a": "tok-33", "quiz-b": "tok-44"]], course: "unit-3", assignment: "quiz-b"), "tok-44") }
    func testBoundary1() { XCTAssertNil(SubmissionLookup.value(data: ["unit-3": [:]], course: "unit-3", assignment: "quiz-a")) }
}
