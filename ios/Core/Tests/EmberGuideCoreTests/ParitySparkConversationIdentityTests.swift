import XCTest
@testable import EmberGuideCore
final class ParitySparkConversationIdentityTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkConversationIdentity.valid(key: "k", id: "k", title: "  hi  ", legacy: false), true) }
    func testBoundary1() { XCTAssertEqual(SparkConversationIdentity.valid(key: "K", id: "k", title: "Math", legacy: false), false) }
}
