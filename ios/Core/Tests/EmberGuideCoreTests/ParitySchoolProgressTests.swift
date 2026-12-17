import XCTest
@testable import EmberGuideCore
final class ParitySchoolProgressTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SchoolProgress.counts([true,false,true,true],closed:[3],overrides:[:],today:1), [1,1,2]) }
    func testBoundary1() { XCTAssertEqual(SchoolProgress.counts([true,true,false,true],closed:[2],overrides:[2:true],today:3), [3,1,4]) }
}
