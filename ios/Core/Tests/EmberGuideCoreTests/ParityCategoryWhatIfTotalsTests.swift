import XCTest
@testable import EmberGuideCore
final class ParityCategoryWhatIfTotalsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CategoryWhatIfTotals.apply(totals:["math":[4.0,8.0]], category:"math", score:0.0, possible:4.0), ["math":[4.0,12.0]]) }
    func testBoundary1() { XCTAssertEqual(CategoryWhatIfTotals.apply(totals:["a":[1.0,2.0],"b":[3.0,4.0]], category:"c", score:6.0, possible:3.0), ["a":[1.0,2.0],"b":[3.0,4.0],"c":[6.0,3.0]]) }
}
