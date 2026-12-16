import XCTest
@testable import EmberGuideCore
final class ParityModuleSectionsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleSections.groups([(true,1,"H"),(false,1,"A"),(false,0,"B")]), [[0,1,2]]) }
    func testBoundary1() { XCTAssertEqual(ModuleSections.groups([(true,0,"Week"),(false,0,"Monday"),(false,0,"NotDay"),(false,0,"Tuesday")]), [[0],[1,2,3]]) }
}
