import XCTest
@testable import EmberGuideCore
final class SparkSourceExcerptTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkSourceExcerpt.excerpt(body:" Hello\n---\n",limit:4),"Hell")
        XCTAssertNil(SparkSourceExcerpt.excerpt(body:" ",limit:8))
    }
    func testEdgeCase() {
        XCTAssertEqual(SparkSourceExcerpt.excerpt(body: "\n\n  Delta\n---  \n", limit: 12), "Delta")
    }
}
