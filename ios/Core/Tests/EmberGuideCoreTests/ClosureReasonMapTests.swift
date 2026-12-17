import XCTest
@testable import EmberGuideCore
final class ClosureReasonMapTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ClosureReasonMap.reasons(days:[1,2,4],closures:[(0,2,"A"),(2,3,"B"),(1,1,"A")]),[1:["A"],2:["A","B"]])
        XCTAssertEqual(ClosureReasonMap.reasons(days:[],closures:[]),[:])
    }
    func testEdgeCase() {
    let mapped = ClosureReasonMap.reasons(days: [3, 5], closures: [(2, 4, "Y"), (3, 4, "Y"), (6, 7, "Z")])
    XCTAssertEqual(mapped[3], ["Y"])
    XCTAssertNil(mapped[5])
}
}
