import XCTest
@testable import EmberGuideCore
final class ParityDueChangesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DueChanges.indices([(true, Date(timeIntervalSince1970: 100), nil), (true, Date(timeIntervalSince1970: 200), Date(timeIntervalSince1970: 200))]), [0]) }
    func testBoundary1() { XCTAssertEqual(DueChanges.indices([(false, Date(timeIntervalSince1970: 300), Date(timeIntervalSince1970: 400)), (true, nil, nil), (true, Date(timeIntervalSince1970: 500), Date(timeIntervalSince1970: 600))]), [2]) }
}
