import XCTest
@testable import EmberGuideCore
final class ParityDashboardCatalogOverlayTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DashboardCatalogOverlay.merge(base:["a":"1","b":"2"], modules:["a":"3"], assignments:["b":"4","c":"5"]), ["a":"3","b":"4","c":"5"]) }
    func testBoundary1() { XCTAssertEqual(DashboardCatalogOverlay.merge(base:["title":"Math"], modules:["title":""], assignments:[:]), ["title":""]) }
}
