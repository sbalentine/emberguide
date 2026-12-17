import XCTest
@testable import EmberGuideCore
final class SparkRenamePreviewTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkRenamePreview.allowed(title:" Lab ",statuses:["completed"]),true)
        XCTAssertEqual(SparkRenamePreview.allowed(title:"Lab",statuses:["pending"]),false)
        XCTAssertEqual(SparkRenamePreview.allowed(title:" ",statuses:[]),false)
    }
    func testEdgeCase() {
        let exactly120 = String(repeating: "a", count: 120)
        XCTAssertEqual(SparkRenamePreview.allowed(title: exactly120, statuses: ["completed"]), true)
        let tooLong = String(repeating: "a", count: 121)
        XCTAssertEqual(SparkRenamePreview.allowed(title: tooLong, statuses: []), false)
        XCTAssertEqual(SparkRenamePreview.allowed(title: "Lab", statuses: ["PENDING"]), false)
    }
}
