import XCTest
@testable import EmberGuideCore
final class SparkModuleDetailsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkModuleDetails.details(kind:"Quiz",due:"Fri",label:"Done",score:"8/9"),"Quiz; due Fri; Done 8/9")
        XCTAssertEqual(SparkModuleDetails.details(kind:"Page",due:nil,label:nil,score:"1"),"Page")
        XCTAssertNil(SparkModuleDetails.details(kind:"SubHeader",due:nil,label:nil,score:nil))
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkModuleDetails.details(kind: "Quiz", due: nil, label: "Done", score: nil), "Quiz; Done")
}
}
