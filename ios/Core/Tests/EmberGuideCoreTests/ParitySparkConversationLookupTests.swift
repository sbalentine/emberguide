import XCTest
@testable import EmberGuideCore
final class ParitySparkConversationLookupTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(SparkConversationLookup.index(id: "a", validFormat: true, keys: [])) }
    func testBoundary1() { XCTAssertEqual(SparkConversationLookup.index(id: "a", validFormat: true, keys: ["x", "y", "a"]), 2) }
}
