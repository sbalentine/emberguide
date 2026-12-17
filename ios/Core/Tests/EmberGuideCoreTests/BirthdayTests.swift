import XCTest
@testable import EmberGuideCore
final class BirthdayTests: XCTestCase {
    func testContract() {
        XCTAssertTrue(Birthday.valid(nil,nil))
        XCTAssertTrue(Birthday.valid(2,29))
        XCTAssertFalse(Birthday.valid(2,30))
        XCTAssertFalse(Birthday.valid(11,31))
        XCTAssertFalse(Birthday.valid(13,1))
    }
    func testEdgeCase() {
    XCTAssertTrue(Birthday.valid(12, 31))
    XCTAssertFalse(Birthday.valid(0, 15))
    XCTAssertFalse(Birthday.valid(4, 32))
    XCTAssertFalse(Birthday.valid(1, 0))
}
}
