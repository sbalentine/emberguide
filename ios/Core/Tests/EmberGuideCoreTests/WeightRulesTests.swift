import XCTest
@testable import EmberGuideCore
final class WeightRulesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeightRules.valid([(" Final ",50),("final",20)],weighted:true),false)
        XCTAssertEqual(WeightRules.valid([("Lab",70),("Test",30)],weighted:true),true)
        XCTAssertEqual(WeightRules.valid([],weighted:true),false)
        XCTAssertEqual(WeightRules.valid([("Lab",80),("Quiz",21)],weighted:false),false)
    }
    func testEdgeCase() {
    XCTAssertTrue(WeightRules.valid([("Lab", 0), ("Test", 0)], weighted: false))
    XCTAssertFalse(WeightRules.valid([("Lab", 0), ("Test", 0)], weighted: true))
}
}
