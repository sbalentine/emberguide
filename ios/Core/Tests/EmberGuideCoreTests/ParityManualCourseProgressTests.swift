import XCTest
@testable import EmberGuideCore
final class ParityManualCourseProgressTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ManualCourseProgress.counts(rows:[("c",true)]), ["c":[1,1]]) }
    func testBoundary1() { XCTAssertEqual(ManualCourseProgress.counts(rows:[("d",true),("e",false),("d",true)]), ["d":[2,2],"e":[0,1]]) }
}
