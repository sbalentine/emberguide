import XCTest
@testable import EmberGuideCore
final class DigestGradesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestGrades.indices([nil,0,604800,604801,100],now:604800),[2,4,1])
        XCTAssertEqual(DigestGrades.indices([0,1],now:604801),[1])
    }
    func testEdgeCase() {
    XCTAssertEqual(DigestGrades.indices([604801, 604800], now: 604800), [1])
}
}
