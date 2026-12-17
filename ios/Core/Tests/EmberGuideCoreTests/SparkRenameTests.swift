import XCTest
@testable import EmberGuideCore
final class SparkRenameTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkRename.title("  Notes  ",statuses:["completed"]),"Notes")
        XCTAssertNil(SparkRename.title("Title",statuses:["pending"]))
        XCTAssertNil(SparkRename.title(String(repeating:"X",count:121),statuses:[]))
    }
    func testEdgeCase() {
    XCTAssertNil(SparkRename.title("   ", statuses: ["completed"]))
    XCTAssertEqual(
        SparkRename.title(String(repeating: "Z", count: 120), statuses: []),
        String(repeating: "Z", count: 120)
    )
    XCTAssertNil(SparkRename.title("Notes", statuses: ["pending", "completed"]))
}
}
