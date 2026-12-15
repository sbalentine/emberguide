import XCTest
@testable import EmberGuideCore
final class PageLinksTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PageLinks.next("<a>; rel=\"prev\", </courses?page=3>; rel=\"next\""),"/courses?page=3")
        XCTAssertNil(PageLinks.next("<a>; rel=\"last\""))
        XCTAssertNil(PageLinks.next(nil))
    }
    func testEdgeCase() {
    let header = "  </x?a=1&b=2>; rel=\"next\"  ,  </y>; rel=\"prev\""
    XCTAssertEqual(PageLinks.next(header), "/x?a=1&b=2")
}
}
