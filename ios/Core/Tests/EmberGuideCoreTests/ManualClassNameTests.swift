import XCTest
@testable import EmberGuideCore
final class ManualClassNameTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ManualClassName.validated("  Piano "), "Piano")
        XCTAssertNil(ManualClassName.validated("  "))
        XCTAssertNil(ManualClassName.validated(String(repeating:"A",count:81)))
    }
    func testEdgeCase() {
        let boundary = String(repeating: "A", count: 80)
        XCTAssertEqual(ManualClassName.validated("\n" + boundary + "\n"), boundary)
        XCTAssertEqual(ManualClassName.validated("  Music Theory 101\n"), "Music Theory 101")
    }
}
