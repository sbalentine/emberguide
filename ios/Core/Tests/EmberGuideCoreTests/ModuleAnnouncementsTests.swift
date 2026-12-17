import XCTest
@testable import EmberGuideCore
final class ModuleAnnouncementsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleAnnouncements.texts(notes:[nil,"a","","b"]),["a","","b"])
        XCTAssertEqual(ModuleAnnouncements.texts(notes:[]),[])
    }
    func testEdgeCase() {
    let notes: [String?] = [nil, "", "b", nil]
    XCTAssertEqual(ModuleAnnouncements.texts(notes: notes), ["", "b"])
    XCTAssertEqual(ModuleAnnouncements.texts(notes: [nil, nil]).count, 0)
}
}
