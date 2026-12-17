import XCTest
@testable import EmberGuideCore
final class ParityJournalFeedbackIndicesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(JournalFeedbackIndices.indices(previous:[], current:["a","a","b"]), [0, 1, 2]) }
    func testBoundary1() { XCTAssertEqual(JournalFeedbackIndices.indices(previous:["a","b"], current:["b","c","a","d"]), [1, 3]) }
}
