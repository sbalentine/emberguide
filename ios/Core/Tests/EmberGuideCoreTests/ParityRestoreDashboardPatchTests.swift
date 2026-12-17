import XCTest
@testable import EmberGuideCore
final class ParityRestoreDashboardPatchTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(RestoreDashboardPatch.apply(previous:["a":"1"], cache:["a":"2"]), ["a":"2"]) }
    func testBoundary1() { XCTAssertNil(RestoreDashboardPatch.apply(previous:nil, cache:[:])) }
}
