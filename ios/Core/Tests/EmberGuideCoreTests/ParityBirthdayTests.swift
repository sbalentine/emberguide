import XCTest
@testable import EmberGuideCore
final class ParityBirthdayTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(Birthday.valid(nil, 5), false) }
    func testBoundary1() { XCTAssertEqual(Birthday.valid(1, 31), true) }
}
