import XCTest
@testable import EmberGuideCore
final class ParityDigestGradesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestGrades.indices([nil, nil], now: 0), []) }
    func testBoundary1() { XCTAssertEqual(DigestGrades.indices([10, 20, 30], now: 30), [2, 1, 0]) }
}
