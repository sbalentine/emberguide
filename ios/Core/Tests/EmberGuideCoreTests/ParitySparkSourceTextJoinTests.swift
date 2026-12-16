import XCTest
@testable import EmberGuideCore
final class ParitySparkSourceTextJoinTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkSourceTextJoin.text(entries:[["type":"text","text":"One\r\nTwo"],["type":"text"],["type":"text","text":"Three"]],), "One\nTwo\nThree") }
    func testBoundary1() { XCTAssertEqual(SparkSourceTextJoin.text(entries:[["type":"Text","text":"Header"],["type":"text","text":""],["type":"text","text":"Body"]],), "\nBody") }
}
