import XCTest
@testable import EmberGuideCore
final class ParitySparkSourceDeduplicationTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkSourceDeduplication.unique(rows:[], limit:3), []) }
    func testBoundary1() { XCTAssertEqual(SparkSourceDeduplication.unique(rows:[["url":"b","title":"B"],["url":"a","title":"A"],["url":"b","title":"B2"]], limit:2), [["url":"b","title":"B"],["url":"a","title":"A"]]) }
}
