import XCTest
@testable import EmberGuideCore
final class ParityModuleAnnouncementsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleAnnouncements.texts(notes:["a", nil, "b"]), ["a", "b"]) }
    func testBoundary1() { XCTAssertEqual(ModuleAnnouncements.texts(notes:["", ""]), ["", ""]) }
}
