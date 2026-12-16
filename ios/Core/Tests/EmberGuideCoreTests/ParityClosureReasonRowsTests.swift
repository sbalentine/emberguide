import XCTest
@testable import EmberGuideCore
final class ParityClosureReasonRowsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ClosureReasonRows.labels(reasons: ["Snow"], manual: true, title: "Teacher training"), ["Teacher training"]) }
    func testBoundary1() { XCTAssertEqual(ClosureReasonRows.labels(reasons: ["Holiday", "Holiday", "Maintenance"], manual: false, title: nil), ["Holiday", "Maintenance"]) }
}
