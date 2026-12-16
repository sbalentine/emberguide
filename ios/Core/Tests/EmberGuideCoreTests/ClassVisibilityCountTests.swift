import XCTest
@testable import EmberGuideCore
final class ClassVisibilityCountTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ClassVisibilityCount.hiddenCount(active:[1,2,3],hidden:[2,5]),1)
        XCTAssertEqual(ClassVisibilityCount.hiddenCount(active:[],hidden:[1]),0)
        XCTAssertEqual(ClassVisibilityCount.hiddenCount(active:[2,2],hidden:[2,2]),1)
    }
    func testEdgeCase() {
    XCTAssertEqual(ClassVisibilityCount.hiddenCount(active: [7, 7, 8], hidden: [7, 9]), 1)
    XCTAssertEqual(ClassVisibilityCount.hiddenCount(active: [4, 5, 6], hidden: [10]), 0)
}
}
