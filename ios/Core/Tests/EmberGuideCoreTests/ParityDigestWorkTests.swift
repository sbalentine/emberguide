import XCTest
@testable import EmberGuideCore
final class ParityDigestWorkTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestWork.indices([("A", nil, "Zeta", 2, 40, false), ("A", nil, "Alpha", 2, 40, false), ("B", "9", "Beta", 2, 10, false)], day:2), [2, 1, 0]) }
    func testBoundary1() { XCTAssertEqual(DigestWork.indices([("E", "7", "First", 6, 0, false), ("E", "7", "Second", 6, 0, false), ("F", nil, "Third", 6, 0, true)], day:6), [0]) }
}
