import XCTest
@testable import EmberGuideCore
final class BackupHistoryShapeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BackupHistoryShape.valid(countTypes:[],badgesValid:true),true)
        XCTAssertEqual(BackupHistoryShape.valid(countTypes:nil,badgesValid:true),false)
        XCTAssertEqual(BackupHistoryShape.valid(countTypes:["integer","string"],badgesValid:true),false)
    }
    func testEdgeCase() {
    XCTAssertEqual(BackupHistoryShape.valid(countTypes: ["Integer", "INTEGER"], badgesValid: true), true)
    XCTAssertEqual(BackupHistoryShape.valid(countTypes: [], badgesValid: false), false)
}
}
