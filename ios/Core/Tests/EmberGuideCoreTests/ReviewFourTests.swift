import XCTest
@testable import EmberGuideCore
final class ReviewFourTests:XCTestCase {
    func testWhitespace() {
        XCTAssertFalse(WeightRules.valid([("\n",30)],weighted:true))
        XCTAssertFalse(WeightRules.valid([("Quiz\n",30),("quiz",20)],weighted:true))
    }
    func testDateSyntax() {
        XCTAssertFalse(SchoolDayEdits.valid(["2026-+3-01":"school"],start:"2026-01-01",end:"2026-12-31"))
    }
    func testTimeTiesAndOverflow() {
        XCTAssertEqual(DigestGrades.indices([10,10],now:10),[1,0])
        XCTAssertEqual(DigestGrades.indices([Int.min],now:Int.min),[0])
        XCTAssertEqual(SparkModelChoice.index([("loaded",Int.min),("loaded",0)]),1)
    }
}
