import XCTest
@testable import EmberGuideCore
final class ModuleUniqueLinksTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleUniqueLinks.indices(urls:["b","a","b","c"]),[0,1,3])
        XCTAssertEqual(ModuleUniqueLinks.indices(urls:[]),[])
    }
    func testEdgeCase() {
        XCTAssertEqual(ModuleUniqueLinks.indices(urls: ["a", "a", "a"]), [0])
        XCTAssertEqual(ModuleUniqueLinks.indices(urls: ["x", "y", "x", "y", "z"]), [0, 1, 4])
        XCTAssertEqual(ModuleUniqueLinks.indices(urls: ["", "", " "]), [0, 2])
    }
}
