import XCTest
@testable import EmberGuideCore
final class ParityClosureLabelsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ClosureLabels.clean(["mon":"abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij"], overrides:["mon":"no_school"]), ["mon":"abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij"]) }
    func testBoundary1() { XCTAssertNil(ClosureLabels.clean(["wed":"   "], overrides:["wed":"no_school"])) }
}
