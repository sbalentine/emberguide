import XCTest
@testable import EmberGuideCore
final class ParityClosureEntriesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ClosureEntries.parse("2026-02-01 | "), ["2026-02-01":""]) }
    func testBoundary1() { XCTAssertEqual(ClosureEntries.parse("2026-02-07 | Camp\n2026-02-07 | Camp"), ["2026-02-07":"Camp"]) }
}
