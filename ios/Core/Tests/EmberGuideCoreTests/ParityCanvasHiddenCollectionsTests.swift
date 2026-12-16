import XCTest
@testable import EmberGuideCore
final class ParityCanvasHiddenCollectionsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CanvasHiddenCollections.filter(data:["missing":["x"],"upcoming":[],"teacher":["y"]], hidden:[]), ["grades":[],"missing":["x"],"upcoming":[],"teacher":["y"]]) }
    func testBoundary1() { XCTAssertEqual(CanvasHiddenCollections.filter(data:["upcoming":["p","q","r"],"grades":["q"]], hidden:["q"]), ["grades":[],"missing":[],"upcoming":["p","r"]]) }
}
