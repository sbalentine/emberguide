import XCTest
@testable import EmberGuideCore
final class DigestAvailableSectionsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestAvailableSections.keys(include:true,enabled:false),["profile_name","grade_snapshot","missing","due_today","due_tomorrow","important_calendar_dates","recent_grades","unreviewed_grades","data","mappings"])
        XCTAssertEqual(DigestAvailableSections.keys(include:true,enabled:true),["profile_name","grade_snapshot","missing","due_today","due_tomorrow","important_calendar_dates","recent_grades","unreviewed_grades","data","mappings","spark_overview"])
    }
    func testEdgeCase() {
    let disabled = DigestAvailableSections.keys(include: false, enabled: true)
    XCTAssertEqual(disabled, DigestAvailableSections.base)
    XCTAssertFalse(disabled.contains(DigestAvailableSections.optional))
    let both = DigestAvailableSections.keys(include: true, enabled: true)
    XCTAssertEqual(both.last, "spark_overview")
    XCTAssertEqual(Set(DigestAvailableSections.keys(include: true, enabled: false)).count,
                   DigestAvailableSections.keys(include: true, enabled: false).count)
}
}
