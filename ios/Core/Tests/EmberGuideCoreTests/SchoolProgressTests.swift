import XCTest
@testable import EmberGuideCore
final class SchoolProgressTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SchoolProgress.counts([true,true,false,true],closed:[1],overrides:[2:true],today:2),[1,2,3])
        XCTAssertEqual(SchoolProgress.counts([],closed:[],overrides:[:],today:0),[0,0,0])
    }
    func testEdgeCase() {
    XCTAssertEqual(SchoolProgress.counts([false, true], closed: [0], overrides: [0: true], today: 2), [2, 0, 2])
}
}
