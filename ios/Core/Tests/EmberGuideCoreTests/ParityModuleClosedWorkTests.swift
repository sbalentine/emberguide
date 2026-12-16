import XCTest
@testable import EmberGuideCore
final class ParityModuleClosedWorkTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleClosedWork.ids(rows:[(7,true,false,4,4),(8,true,false,nil,4),(9,true,false,5,4)],now:4), [7, 8]) }
    func testBoundary1() { XCTAssertEqual(ModuleClosedWork.ids(rows:[(21,true,false,nil,5),(22,true,false,nil,2),(23,true,false,3,2)],now:2), [22]) }
}
