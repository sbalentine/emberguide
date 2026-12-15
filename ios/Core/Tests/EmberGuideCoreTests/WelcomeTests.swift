import XCTest
@testable import EmberGuideCore
final class WelcomeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(Welcome.greeting(11,nil,"Max B"),"Good morning, Max!")
        XCTAssertEqual(Welcome.greeting(12,"Ann",nil),"Good afternoon, Ann!")
        XCTAssertEqual(Welcome.greeting(17,nil,nil),"Good evening, there!")
    }
    func testEdgeCase() {
    XCTAssertEqual(Welcome.greeting(0, "   ", nil), "Good morning, there!")
    XCTAssertEqual(Welcome.greeting(23, "Ada Lovelace", nil), "Good evening, Ada!")
    XCTAssertEqual(Welcome.greeting(12, nil, "  John  Doe  "), "Good afternoon, John!")
}
}
