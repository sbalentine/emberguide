import XCTest
@testable import EmberGuideCore
final class ParityMissingChangesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(MissingChanges.events([], ["1:1"]), ["assignment_missing:1:1"]) }
    func testBoundary1() { XCTAssertEqual(MissingChanges.events(["3:1","3:2"], ["3:2","4:1","5:3","4:1"]), ["assignment_missing:4:1","assignment_missing:5:3","assignment_no_longer_missing:3:1"]) }
}
