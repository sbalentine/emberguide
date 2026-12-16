import XCTest
@testable import EmberGuideCore
final class ParityVisibleSubmissionIndexTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(VisibleSubmissionIndex.visible(entries:["a":[:],"b":["c":"ok"],"d":[:]], hidden:[]), ["a":[:],"b":["c":"ok"],"d":[:]]) }
    func testBoundary1() { XCTAssertEqual(VisibleSubmissionIndex.visible(entries:["a":["b":"ok"],"c":["d":"no"],"e":[:]], hidden:["a","c","e"]), [:]) }
}
