import XCTest
@testable import EmberGuideCore
final class ModuleLinkLabelsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleLinkLabels.labels(links:[(nil,"bad"),("x",""),("y","Go")]),["x","Go"])
        XCTAssertEqual(ModuleLinkLabels.labels(links:[]),[])
    }
    func testEdgeCase() {
    let links: [(String?, String)] = [("a", "Alpha"), (nil, "Beta"), ("b", "")]
    XCTAssertEqual(ModuleLinkLabels.labels(links: links), ["Alpha", "b"])
}
}
