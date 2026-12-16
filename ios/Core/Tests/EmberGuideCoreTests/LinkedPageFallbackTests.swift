import XCTest
@testable import EmberGuideCore
final class LinkedPageFallbackTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(LinkedPageFallback.record(saved:nil,url:"u",label:"L"),["url":"u","title":"L","error":"Could not refresh this linked page. Open it in Canvas or try refreshing again."])
        XCTAssertEqual(LinkedPageFallback.record(saved:["text":"A"],url:"x",label:"X"),["text":"A","error":"Could not refresh this linked page. Open it in Canvas or try refreshing again."])
    }
    func testEdgeCase() {
    let result = LinkedPageFallback.record(saved: ["error": "stale"], url: "u", label: "L")
    XCTAssertEqual(result["error"], "Could not refresh this linked page. Open it in Canvas or try refreshing again.")
    XCTAssertNil(result["url"])
}
}
