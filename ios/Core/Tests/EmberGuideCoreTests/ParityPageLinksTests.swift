import XCTest
@testable import EmberGuideCore
final class ParityPageLinksTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(PageLinks.next("</a>; rel=\"next\", </b>; rel=\"next\""), "/a") }
    func testBoundary1() { XCTAssertNil(PageLinks.next("<>; rel=\"next\"")) }
}
