import XCTest
@testable import EmberGuideCore
final class ParityBadgeCatalogTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BadgeCatalog.names("no_missing"), [5:"Fresh Start",10:"Neat Streak",20:"Clean Sweep",30:"Slate Champion"]) }
    func testBoundary1() { XCTAssertEqual(BadgeCatalog.names("graded_assignments"), [25:"Quest Accepted",50:"Quest Collector",100:"Century Club",200:"Legend of the Backpack"]) }
}
