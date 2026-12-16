import XCTest
@testable import EmberGuideCore
final class ParityModuleLinkLabelsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleLinkLabels.labels(links:[("u1",""),("u2","Label")]), ["u1","Label"]) }
    func testBoundary1() { XCTAssertEqual(ModuleLinkLabels.labels(links:[(nil,"x"),("u3","")]), ["u3"]) }
}
