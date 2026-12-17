import XCTest
@testable import EmberGuideCore
final class ParityModuleSubmissionJoinTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleSubmissionJoin.indices(ids:["a","b","c"], submissions:["c","b","a"]), [2,1,0]) }
    func testBoundary1() { XCTAssertEqual(ModuleSubmissionJoin.indices(ids:["x","y","x"], submissions:["x","z","x"]), [2,nil,2]) }
}
