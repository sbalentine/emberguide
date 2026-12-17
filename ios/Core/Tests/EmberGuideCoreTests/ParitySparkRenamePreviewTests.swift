import XCTest
@testable import EmberGuideCore
final class ParitySparkRenamePreviewTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkRenamePreview.allowed(title: " a ", statuses: ["completed"]), true) }
    func testBoundary1() { XCTAssertEqual(SparkRenamePreview.allowed(title: "Lab", statuses: ["pEndInG"]), false) }
}
