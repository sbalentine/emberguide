import XCTest
@testable import EmberGuideCore
final class GradeBadgeTextTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeBadgeText.text(percent:"90",letter:"A-",label:nil),"90% · A-")
        XCTAssertEqual(GradeBadgeText.text(percent:"70",letter:"C-",label:"<70%"),"<70% · C-")
        XCTAssertNil(GradeBadgeText.text(percent:nil,letter:"",label:nil))
    }
    func testEdgeCase() {
    XCTAssertEqual(GradeBadgeText.text(percent: "85", letter: "B", label: "Custom"), "Custom · B")
}
}
