import XCTest
@testable import EmberGuideCore
final class ParityClassificationRetryTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ClassificationRetry.canApply(enabled:true, mode:"weighted", before:["1":"A","2":"B"], after:["2":"B","1":"A"]), true) }
    func testBoundary1() { XCTAssertEqual(ClassificationRetry.canApply(enabled:true, mode:"weighted", before:["1":"A"], after:[:]), false) }
}
