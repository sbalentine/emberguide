import XCTest
@testable import EmberGuideCore
final class ParityFeedbackChangesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(FeedbackChanges.indices(previous: [], current: ["a", "b"]), [0, 1]) }
    func testBoundary1() { XCTAssertEqual(FeedbackChanges.indices(previous: ["a", "b"], current: ["b", "a"]), []) }
}
