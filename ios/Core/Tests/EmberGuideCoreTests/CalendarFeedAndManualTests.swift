import XCTest
@testable import EmberGuideCore
final class CalendarFeedAndManualTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarFeedAndManual.sources(feed:["A","B"],excluded:[0],manual:["A"]),["B","A"])
        XCTAssertEqual(CalendarFeedAndManual.sources(feed:[],excluded:[],manual:["X"]),["X"])
    }
    func testExclusionsOnlyApplyToFeedIndices() {
        XCTAssertEqual(CalendarFeedAndManual.sources(feed:["X","Y","X"], excluded:[1,1,10,-1], manual:["Y","X"]), ["X","X","Y","X"])
    }
}

extension CalendarFeedAndManualTests {
    func testLocalImportDates() throws {
        let text = """
        BEGIN:VCALENDAR
        BEGIN:VEVENT
        DTSTART;VALUE=DATE:20270313
        DTEND;VALUE=DATE:20270316
        SUMMARY:Spring
         break
        END:VEVENT
        BEGIN:VEVENT
        DTSTART:20270314
        SUMMARY:Staff day
        END:VEVENT
        BEGIN:VEVENT
        DTSTART:20270314
        SUMMARY:Weekly
        RRULE:FREQ=WEEKLY
        END:VEVENT
        END:VCALENDAR
        """
        let result = try XCTUnwrap(SchoolDateImport(text:text,zone:TimeZone(identifier:"America/Los_Angeles")!))
        XCTAssertEqual(result.days["2027-03-14"],["Springbreak","Staff day"])
        XCTAssertEqual(result.days.count,3)
        XCTAssertNil(result.days["2027-03-16"])
        XCTAssertEqual(result.skipped,1)
        XCTAssertNil(SchoolDateImport(text:"bad"))
        XCTAssertNil(SchoolDateImport(text:String(repeating:"a",count:1048577)))
    }
}

extension CalendarFeedAndManualTests {
    private func repeating(_ start:String,_ rule:String,_ extra:String = "") -> [String]? {
        let text = """
        BEGIN:VCALENDAR
        BEGIN:VEVENT
        DTSTART;VALUE=DATE:\(start)
        SUMMARY:Lab day
        RRULE:\(rule)
        \(extra)
        END:VEVENT
        END:VCALENDAR
        """
        return SchoolDateImport(text:text,zone:TimeZone(identifier:"America/Los_Angeles")!)?.days.keys.sorted()
    }
    func testBoundedRecurrenceAndExclusions() {
        XCTAssertEqual(repeating("20270313","FREQ=DAILY;COUNT=3","EXDATE;VALUE=DATE:20270314"),
                       ["2027-03-13","2027-03-15"])
        XCTAssertEqual(repeating("20270301","FREQ=WEEKLY;BYDAY=MO,WE;INTERVAL=2;UNTIL=20270317"),
                       ["2027-03-01","2027-03-03","2027-03-15","2027-03-17"])
        XCTAssertEqual(repeating("20270302","FREQ=MONTHLY;BYDAY=1TU;COUNT=3"),
                       ["2027-03-02","2027-04-06","2027-05-04"])
        XCTAssertEqual(repeating("20270326","FREQ=MONTHLY;BYDAY=-1FR;COUNT=2"),
                       ["2027-03-26","2027-04-30"])
        XCTAssertEqual(repeating("20270131","FREQ=MONTHLY;COUNT=3"),["2027-01-31","2027-03-31","2027-05-31"])
        XCTAssertEqual(repeating("20270313","FREQ=WEEKLY;COUNT=2","DTEND;VALUE=DATE:20270315"),
                       ["2027-03-13","2027-03-14","2027-03-20","2027-03-21"])
    }
    func testUnsupportedRecurrenceCannotCreatePartialSchedule() {
        for rule in ["FREQ=WEEKLY","FREQ=DAILY;COUNT=0","FREQ=DAILY;COUNT=501","FREQ=WEEKLY;COUNT=2;BYDAY=ZZ",
                     "FREQ=MONTHLY;COUNT=2;BYDAY=6TU","FREQ=DAILY;INTERVAL=0;COUNT=3","FREQ=DAILY;COUNT=3;COUNT=4",
                     "FREQ=WEEKLY;COUNT=3;UNTIL=20270808","FREQ=DAILY;UNTIL=20270231"] {
            XCTAssertNil(repeating("20270301",rule),rule)
        }
        XCTAssertNil(repeating("20270301T180000Z","FREQ=WEEKLY;COUNT=2"))
        XCTAssertNil(repeating("20270301","FREQ=WEEKLY;COUNT=2","EXDATE:INVALID"))
    }
}

extension CalendarFeedAndManualTests {
    func testTimedSchedulesAcrossZones() {
        func days(_ spec:String,_ rule:String,_ extra:String = "") -> [String]? {
            let feed = "BEGIN:VCALENDAR\nBEGIN:VEVENT\nSUMMARY:Practice\nDTSTART" + spec + "\nRRULE:" + rule + "\n" + extra + "\nEND:VEVENT\nEND:VCALENDAR"
            return SchoolDateImport(text:feed,zone:TimeZone(identifier:"America/Los_Angeles")!)?.days.keys.sorted()
        }
        XCTAssertEqual(days(":20270313T073000Z","FREQ=DAILY;COUNT=3"),["2027-03-12","2027-03-13","2027-03-15"])
        let local = ";TZID=America/New_York:20270313T013000"
        XCTAssertEqual(days(local,"FREQ=DAILY;COUNT=3","EXDATE;TZID=America/New_York:20270314T013000"),["2027-03-12","2027-03-14"])
        XCTAssertEqual(days(local,"FREQ=DAILY;UNTIL=20270315T050000Z"),["2027-03-12","2027-03-13"])
        XCTAssertNil(days(";TZID=Bad/Zone:20270313T053000","FREQ=DAILY;COUNT=3"))
        XCTAssertNil(days(local,"FREQ=DAILY;COUNT=3","EXDATE:bad"))
    }
}
