import XCTest
@testable import EmberGuideCore
final class ParitySparkConversationTitleTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkConversationTitle.valid(title:"Hi\nthere", source:nil), true) }
    func testBoundary1() { XCTAssertEqual(SparkConversationTitle.valid(title:"  Manual  ", source:" manual "), false) }
}
