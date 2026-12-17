import XCTest
@testable import EmberGuideCore
final class ParitySchoolYearBoundsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SchoolYearBounds.valid(Date(timeIntervalSince1970: 86399), Date(timeIntervalSince1970: 47606399)), true) }
    func testBoundary1() { XCTAssertEqual(SchoolYearBounds.valid(Date(timeIntervalSince1970: 172800), Date(timeIntervalSince1970: 172799)), false) }
}
