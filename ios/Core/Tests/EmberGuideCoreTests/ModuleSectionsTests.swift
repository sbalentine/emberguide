import XCTest
@testable import EmberGuideCore
final class ModuleSectionsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleSections.groups([(true,0,"Note"),(false,0,"Monday"),(false,0,"Tuesday")]),[[0],[1,2]])
        XCTAssertEqual(ModuleSections.groups([(true,0,"Week"),(false,1,"A"),(false,0,"B")]),[[0,1],[2]])
        XCTAssertEqual(ModuleSections.groups([(false,0,"A"),(true,0,"B"),(false,0,"C")]),[[0],[1,2]])
    }
    func testEdgeCase() {
        XCTAssertEqual(ModuleSections.groups([(true,0,"A"),(true,0,"B"),(false,1,"x"),(false,2,"y"),(false,0,"z")]),[[0],[1,2,3],[4]])
    }
}
