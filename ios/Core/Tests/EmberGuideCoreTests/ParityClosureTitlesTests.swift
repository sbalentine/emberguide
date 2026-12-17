import XCTest
@testable import EmberGuideCore
final class ParityClosureTitlesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ClosureTitles.titles(["2026-01-01":"no_school","2026-01-02":"no_school"], labels: ["2026-01-01":"Winter break"]), ["2026-01-01":"Winter break","2026-01-02":"No school"]) }
    func testBoundary1() { XCTAssertEqual(ClosureTitles.titles(["2026-12-25":"no_school"], labels: ["2026-12-25":""]), ["2026-12-25":""]) }
}
