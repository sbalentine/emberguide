import XCTest
@testable import EmberGuideCore
final class MissingChangesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(MissingChanges.events(nil,["1:2"]),[])
        XCTAssertEqual(MissingChanges.events(["1:2","1:3"],["1:3","2:2","2:2"]),["assignment_missing:2:2","assignment_no_longer_missing:1:2"])
    }
    func testEdgeCase() {
    XCTAssertEqual(
        MissingChanges.events(["1:1", "2:2", "1:1"], ["2:2", "3:3", "2:2"]),
        ["assignment_missing:3:3", "assignment_no_longer_missing:1:1"]
    )
}
}
