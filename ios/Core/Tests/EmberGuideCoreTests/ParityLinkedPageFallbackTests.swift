import XCTest
@testable import EmberGuideCore
final class ParityLinkedPageFallbackTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(LinkedPageFallback.record(saved:["url":"https://saved.example/one","title":"Saved One"], url:"https://new.example", label:"New"), ["url":"https://saved.example/one","title":"Saved One","error":"Could not refresh this linked page. Open it in Canvas or try refreshing again."]) }
    func testBoundary1() { XCTAssertEqual(LinkedPageFallback.record(saved:[:], url:"https://only.example/two", label:"Two"), ["error":"Could not refresh this linked page. Open it in Canvas or try refreshing again."]) }
}
