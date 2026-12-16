import XCTest
@testable import EmberGuideCore
final class ParityGradeChangesTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(GradeChanges.kind(previous: nil, current: nil, initial: false)) }
    func testBoundary1() { XCTAssertNil(GradeChanges.kind(previous: 0.0, current: 0.0, initial: false)) }
}
