import XCTest
@testable import EmberGuideCore
final class RecurrenceFieldsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(RecurrenceFields.parse(rule:"FREQ=DAILY;X=a=b;bad;X=two"),["FREQ":"DAILY","X":"two"])
        XCTAssertEqual(RecurrenceFields.parse(rule:""),[:])
    }
    func testEdgeCase() {
    let fields = RecurrenceFields.parse(rule: "TOKEN=a=b=c;IGNORED")
    XCTAssertEqual(fields["TOKEN"], "a=b=c")
    XCTAssertEqual(fields.count, 1)
}
}
