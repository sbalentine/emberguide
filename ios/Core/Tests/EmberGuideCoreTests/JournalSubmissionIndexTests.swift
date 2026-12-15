import XCTest
@testable import EmberGuideCore
final class JournalSubmissionIndexTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(JournalSubmissionIndex.flatten(["1":["2":"x"],"2":["2":"y"]]),["1:2":"x","2:2":"y"])
        XCTAssertEqual(JournalSubmissionIndex.flatten([:]),[:])
    }
    func testEdgeCase() {
    let result = JournalSubmissionIndex.flatten(["c1": ["a1": "s1", "a2": "s2"]])
    XCTAssertEqual(result, ["c1:a1": "s1", "c1:a2": "s2"])
}
}
