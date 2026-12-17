import XCTest
@testable import EmberGuideCore
final class ParityJournalSubmissionIndexTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(JournalSubmissionIndex.flatten(["c1":["a1":"", "a2":"s:2"]]), ["c1:a1":"", "c1:a2":"s:2"]) }
    func testBoundary1() { XCTAssertEqual(JournalSubmissionIndex.flatten(["c1":[:], "c2":["a1":"s1"]]), ["c2:a1":"s1"]) }
}
