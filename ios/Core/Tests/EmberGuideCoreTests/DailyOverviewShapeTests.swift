import XCTest
@testable import EmberGuideCore
final class DailyOverviewShapeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DailyOverviewShape.valid(present:false,bulletsValid:false,generatedDay:nil,day:"A",canvasType:nil),true)
        XCTAssertEqual(DailyOverviewShape.valid(present:true,bulletsValid:true,generatedDay:"B",day:"A",canvasType:nil),false)
        XCTAssertEqual(DailyOverviewShape.valid(present:true,bulletsValid:true,generatedDay:"A",day:"A",canvasType:"string"),true)
    }
    func testEdgeCase() {
        XCTAssertTrue(DailyOverviewShape.valid(present: true, bulletsValid: true, generatedDay: "A", day: "A", canvasType: nil))
        XCTAssertFalse(DailyOverviewShape.valid(present: true, bulletsValid: false, generatedDay: "A", day: "A", canvasType: "string"))
    }
}
