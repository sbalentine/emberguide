import XCTest
@testable import EmberGuideCore
final class ParitySparkLinkedPagesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkLinkedPages.urls(groups:[[],[]]), []) }
    func testBoundary1() { XCTAssertEqual(SparkLinkedPages.urls(groups:[["a","b"],["b","c"]]), ["a","b","c"]) }
}
