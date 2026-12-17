import XCTest
@testable import EmberGuideCore
final class JournalEventOrderTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(JournalEventOrder.combine(previous:true,missing:["m"],resolved:["r"],grades:["g"],due:["d"],submissions:["s"]),["m","r","g","d","s"])
        XCTAssertEqual(JournalEventOrder.combine(previous:false,missing:["x"],resolved:[],grades:[],due:[],submissions:[]),[])
    }
    func testEdgeCase() {
    let result = JournalEventOrder.combine(previous: true, missing: ["a", "b"], resolved: ["c"], grades: [], due: [], submissions: ["d"])
    XCTAssertEqual(result, ["a", "b", "c", "d"])
}
}
