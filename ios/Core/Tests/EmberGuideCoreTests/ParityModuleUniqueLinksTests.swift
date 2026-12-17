import XCTest
@testable import EmberGuideCore
final class ParityModuleUniqueLinksTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleUniqueLinks.indices(urls:["https://a.example/x","https://b.example/y","https://a.example/x"]), [0, 1]) }
    func testBoundary1() { XCTAssertEqual(ModuleUniqueLinks.indices(urls:["https://a.example/x","https://A.example/x","https://a.example/x"]), [0, 1]) }
}
