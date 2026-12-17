import XCTest
@testable import EmberGuideCore
final class ParityManualClassMergeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ManualClassMerge.merge(existing:["bio":"Biology"], manual:[:]), ["bio":"Biology"]) }
    func testBoundary1() { XCTAssertEqual(ManualClassMerge.merge(existing:[:], manual:["math":"Math"]), ["manual-math":"Math"]) }
}
