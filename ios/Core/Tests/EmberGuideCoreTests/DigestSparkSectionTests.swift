import XCTest
@testable import EmberGuideCore
final class DigestSparkSectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestSparkSection.lines(error:"Offline",bullets:["A"],source:"local"),["TODAY AT A GLANCE","Spark overview based on saved school data","Offline",""])
        XCTAssertEqual(DigestSparkSection.lines(error:nil,bullets:["A"],source:"local"),["TODAY AT A GLANCE","Spark overview based on saved school data","- A","local",""])
    }
    func testEdgeCase() {
    let result = DigestSparkSection.lines(error: nil, bullets: [], source: "local")
    XCTAssertEqual(result, ["TODAY AT A GLANCE", "Spark overview based on saved school data", "local", ""])
}
}
