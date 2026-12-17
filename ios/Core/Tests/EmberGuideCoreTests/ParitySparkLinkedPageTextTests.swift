import XCTest
@testable import EmberGuideCore
final class ParitySparkLinkedPageTextTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkLinkedPageText.lines(title:"Math", url:"m", block:"", error:nil), ["Linked class page: Math (m)"]) }
    func testBoundary1() { XCTAssertEqual(SparkLinkedPageText.lines(title:"T", url:"U", block:"b", error:""), ["Linked class page: T (U)b", "  "]) }
}
