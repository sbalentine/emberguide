import XCTest
@testable import EmberGuideCore
final class ParityModuleMissingListTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleMissingList.ids(rows:[(7,"missing"),(2,nil),(7,"missing"),(9,"done"),(5,"missing")]), [7, 5]) }
    func testBoundary1() { XCTAssertEqual(ModuleMissingList.ids(rows:[(6,"missing"),(6,"done"),(6,nil)]), [6]) }
}
