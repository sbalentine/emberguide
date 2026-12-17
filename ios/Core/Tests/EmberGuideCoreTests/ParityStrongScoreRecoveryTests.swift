import XCTest
@testable import EmberGuideCore
final class ParityStrongScoreRecoveryTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(StrongScoreRecovery.remaining(newest:[90,90,80,95], threshold:90, goal:4), 2) }
    func testBoundary1() { XCTAssertEqual(StrongScoreRecovery.remaining(newest:[85,85,85], threshold:85, goal:2), 0) }
}
