import XCTest
@testable import EmberGuideCore
final class SuggestionApprovalSelectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SuggestionApprovalSelection.approved(order:[2,1,3],choices:[1:"a",2:"b"],selected:[1,3]),[1])
        XCTAssertEqual(SuggestionApprovalSelection.approved(order:[],choices:[:],selected:[]),[])
    }
    func testEdgeCase() {
    let order = [7, 7, 8, 9]
    let choices: [Int: String] = [7: "Alpha", 8: "Beta"]
    let selected = [7, 8, 9]
    XCTAssertEqual(SuggestionApprovalSelection.approved(order: order, choices: choices, selected: selected), [7, 8])
}
}
