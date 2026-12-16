import XCTest
@testable import EmberGuideCore
final class SuggestionNameSnapshotTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SuggestionNameSnapshot.names(rows:[("a","First"),("a","Second")]),["a":"First"])
        XCTAssertEqual(SuggestionNameSnapshot.names(rows:[]),[:])
    }
    func testEdgeCase() {
    let input = String(repeating: "é", count: 305)
    let output = SuggestionNameSnapshot.names(rows: [("k", input)])
    XCTAssertEqual(output["k"], String(input.prefix(300)))
}
}
