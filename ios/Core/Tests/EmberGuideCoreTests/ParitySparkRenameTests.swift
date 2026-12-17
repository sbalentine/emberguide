import XCTest
@testable import EmberGuideCore
final class ParitySparkRenameTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkRename.title("   Q   ", statuses: []), "Q") }
    func testBoundary1() { XCTAssertEqual(SparkRename.title("  Weekly   Sync  ", statuses: ["completed"]), "Weekly   Sync") }
}
