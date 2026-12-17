public enum CalendarFeedAndManual {
    public static func sources(feed: [String], excluded: [Int], manual: [String]) -> [String] {
        let hidden = Set(excluded)
        return feed.indices.filter { !hidden.contains($0) }.map { feed[$0] } + manual
    }
}

import Foundation

/// A local copy of school dates. Never follow links or execute calendar alarms.
public struct SchoolDateImport:Sendable, Identifiable {
    public let id = UUID()
    public private(set) var days:[String:[String]] = [:]
    public private(set) var skipped = 0

    private static func timedDays(raw:String,block:[String],rule:String?,zone:TimeZone,budget:inout Int) -> [String]? {
        guard let startLine = block.first(where:{$0.hasPrefix("DTSTART")}) else { return nil }
        let utc = TimeZone(secondsFromGMT:0)!
        func sourceZone(_ line:String,_ value:String) -> TimeZone? {
            let fields = line.prefix { $0 != ":" }.split(separator:";").dropFirst()
            var result:TimeZone?
            for field in fields where field != "VALUE=DATE-TIME" {
                guard field.hasPrefix("TZID="), result == nil, !value.hasSuffix("Z"),
                      let tz = TimeZone(identifier:String(field.dropFirst(5))) else { return nil }
                result = tz
            }
            return result ?? (value.hasSuffix("Z") ? utc : zone)
        }
        guard let source = sourceZone(startLine,raw) else { return nil }
        var cal = Calendar(identifier:.gregorian)
        cal.timeZone = source
        let clock = DateFormatter()
        clock.calendar = cal
        clock.locale = Locale(identifier:"en_US_POSIX")
        clock.dateFormat = "yyyyMMdd'T'HHmmss"
        func parse(_ value:String,_ tz:TimeZone) -> Date? {
            let text = value.hasSuffix("Z") ? String(value.dropLast()) : value
            clock.timeZone = tz
            guard let date = clock.date(from:text),clock.string(from:date) == text else { return nil }
            return date
        }
        guard let instant = parse(raw,source) else { return nil }
        let time = cal.dateComponents([.hour,.minute,.second],from:instant)
        let day = DateFormatter()
        day.calendar = cal
        day.locale = clock.locale
        day.timeZone = source
        day.dateFormat = "yyyy-MM-dd"
        var until:Date?
        var parts = rule?.split(separator:";",omittingEmptySubsequences:false).map(String.init)
        if let index = parts?.firstIndex(where:{$0.hasPrefix("UNTIL=")}),let part = parts?[index] {
            let value = String(part.dropFirst(6))
            guard let end = parse(value,value.hasSuffix("Z") ? utc : source),end >= instant else { return nil }
            until = end
            parts?[index] = "UNTIL=" + day.string(from:end).replacingOccurrences(of:"-",with:"")
        }
        var exclusions = Set<Date>()
        for line in block where line.hasPrefix("EXDATE") {
            guard let colon = line.firstIndex(of:":") else { return nil }
            for entry in line[line.index(after:colon)...].split(separator:",",omittingEmptySubsequences:false) {
                let value = String(entry)
                guard let tz = sourceZone(line,value),let date = parse(value,tz) else { return nil }
                exclusions.insert(date)
            }
        }
        guard let starts = dates(start:cal.startOfDay(for:instant),rule:parts?.joined(separator:";"),
                                calendar:cal,formatter:day,budget:&budget) else { return nil }
        day.timeZone = zone
        var result = [String]()
        for start in starts {
            var c = cal.dateComponents([.year,.month,.day],from:start)
            c.hour = time.hour
            c.minute = time.minute
            c.second = time.second
            guard let merged = cal.date(from:c), cal.dateComponents([.hour,.minute,.second],from:merged) == time else { return nil }
            if !exclusions.contains(merged),merged <= (until ?? .distantFuture) { result.append(day.string(from:merged)) }
        }
        return result
    }

    /// Expand finite rules in the source calendar. Reject the whole series if any part is ambiguous.
    private static func dates(start:Date, rule:String?, calendar:Calendar, formatter:DateFormatter,
                              budget:inout Int) -> [Date]? {
        guard let rule else { return [start] }
        var fields = [String:String]()
        for part in rule.uppercased().split(separator:";",omittingEmptySubsequences:false) {
            let pair = part.split(separator:"=",omittingEmptySubsequences:false)
            guard pair.count == 2, !pair[1].isEmpty, ["FREQ","INTERVAL","BYDAY","COUNT","UNTIL","WKST"].contains(String(pair[0])),
                  fields.updateValue(String(pair[1]),forKey:String(pair[0])) == nil else { return nil }
        }
        guard let frequency = fields["FREQ"], ["DAILY","WEEKLY","MONTHLY"].contains(frequency),
              let step = Int(fields["INTERVAL"] ?? "1"), (1...366).contains(step),
              (fields["COUNT"] == nil) != (fields["UNTIL"] == nil) else { return nil }
        let count = fields["COUNT"].flatMap(Int.init)
        if fields["COUNT"] != nil && !(1...500).contains(count ?? 0) { return nil }
        var until:Date?
        if let raw = fields["UNTIL"] {
            guard raw.count == 8, let day = IcsDate.day(raw,zone:calendar.timeZone),
                  let end = formatter.date(from:day), end >= start else { return nil }
            until = end
        }
        let names = ["SU","MO","TU","WE","TH","FR","SA"]
        guard let weekStart = names.firstIndex(of:fields["WKST"] ?? "MO") else { return nil }
        let firstIndex = calendar.component(.weekday,from:start)-1
        let shift = (firstIndex - weekStart + 7) % 7
        var weekdays = Set([firstIndex])
        var ordinal:Int?
        if let spec = fields["BYDAY"] {
            switch frequency {
            case "WEEKLY":
                weekdays.removeAll()
                for day in spec.split(separator:",",omittingEmptySubsequences:false) {
                    guard let index = names.firstIndex(of:String(day)) else { return nil }
                    weekdays.insert(index)
                }
            case "MONTHLY":
                guard let number = Int(spec.dropLast(2)), (-5...5).contains(number), number != 0,
                      let index = names.firstIndex(of:String(spec.suffix(2))) else { return nil }
                weekdays = [index]
                ordinal = number
            default: return nil
            }
        }
        let firstMonth = calendar.component(.year,from:start)*12 + calendar.component(.month,from:start)
        let firstDay = calendar.component(.day,from:start)
        var output = [Date]()
        var day = start
        for offset in 0...3660 {
            if let until, day > until { return output }
            budget -= 1
            guard budget >= 0 else { return nil }
            let include:Bool
            switch frequency {
            case "DAILY": include = offset % step == 0
            case "WEEKLY":
                include = ((offset + shift)/7) % step == 0 && weekdays.contains((firstIndex + offset)%7)
            default:
                let parts = calendar.dateComponents([.year,.month,.day,.weekday],from:day)
                guard let year = parts.year, let month = parts.month, let number = parts.day, let weekday = parts.weekday else { return nil }
                if (year*12 + month - firstMonth) % step != 0 { include = false }
                else if let ordinal, let range = calendar.range(of:.day,in:.month,for:day) {
                    let n = ordinal > 0 ? (number-1)/7 + 1 : -((range.count-number)/7 + 1)
                    include = weekdays.contains(weekday-1) && n == ordinal
                } else { include = number == firstDay }
            }
            if include {
                output.append(day)
                if output.count == count { return output }
                guard output.count <= 500 else { return nil }
            } else if offset == 0 { return nil }
            if day == until { return output }
            guard let next = calendar.date(byAdding:.day,value:1,to:day) else { return nil }
            day = next
        }
        return nil
    }

    public init?(text:String, zone:TimeZone = .current) {
        guard text.utf8.count <= 1048576 else { return nil }
        let lines = CalendarLines.unfold(text)
        guard lines.contains("BEGIN:VCALENDAR"), lines.contains("END:VCALENDAR") else { return nil }
        guard lines.count <= 50000 else { return nil }
        let events = CalendarBlocks.events(lines)
        guard events.count <= 2000 else { return nil }
        var calendar = Calendar(identifier:.gregorian)
        calendar.timeZone = zone
        let formatter = DateFormatter()
        formatter.calendar = calendar
        formatter.locale = Locale(identifier:"en_US_POSIX")
        formatter.timeZone = zone
        formatter.dateFormat = "yyyy-MM-dd"
        var remaining = 6000
        var budget = 100000
        let replaced = Set(events.filter { $0.contains(where:{ $0.hasPrefix("RECURRENCE-ID") }) }
            .compactMap { $0.first(where:{ $0.hasPrefix("UID:") }) })
        for block in events {
            let fields = EventProperties.parse(Array(block.prefix { $0 != "BEGIN:VALARM" }))
            let title = CalendarEscapes.text(fields["SUMMARY"])
            guard !block.contains("STATUS:CANCELLED"),
                  !block.contains(where:{ $0.hasPrefix("RDATE") || $0.hasPrefix("EXRULE") || $0.hasPrefix("RECURRENCE-ID") || replaced.contains($0) }),
                  block.filter({ $0.hasPrefix("RRULE:") }).count <= 1,
                  !title.isEmpty, title.count <= 200, title.utf8.count <= 1200,
                  let raw = fields["DTSTART"], let key = IcsDate.day(raw,zone:zone),
                  let start = formatter.date(from:key) else { skipped += 1; continue }
            if raw.count > 8 {
                guard let keys = Self.timedDays(raw:raw,block:block,rule:fields["RRULE"],zone:zone,budget:&budget)
                else { skipped += 1; continue }
                remaining -= keys.count
                guard remaining >= 0 else { return nil }
                for key in keys where days[key]?.contains(title) != true { days[key,default:[]].append(title) }
                continue
            }
            var length = 1
            if raw.count == 8, let endRaw = fields["DTEND"] {
                guard let endKey = IcsDate.day(endRaw,zone:zone), let end = formatter.date(from:endKey),
                      let count = calendar.dateComponents([.day],from:start,to:end).day,
                      (1...366).contains(count) else { skipped += 1; continue }
                length = count
            }
            guard (fields["RRULE"] == nil || raw.count == 8),
                  let occurrences = Self.dates(start:start,rule:fields["RRULE"],calendar:calendar,
                                               formatter:formatter,budget:&budget) else { skipped += 1; continue }
            let exclusions = block.filter { $0.hasPrefix("EXDATE") }
            var excluded = Set<String>()
            var valid = true
            for line in exclusions {
                guard let colon = line.firstIndex(of:":") else { valid = false; break }
                for value in line[line.index(after:colon)...].split(separator:",",omittingEmptySubsequences:false) {
                    guard value.count == 8, let day = IcsDate.day(String(value),zone:zone) else { valid = false; break }
                    excluded.insert(day)
                }
            }
            guard valid else { skipped += 1; continue }
            for occurrence in occurrences where !excluded.contains(formatter.string(from:occurrence)) {
                remaining -= length
                guard remaining >= 0 else { return nil }
                for offset in 0..<length {
                    guard let date = calendar.date(byAdding:.day,value:offset,to:occurrence) else { continue }
                    let day = formatter.string(from:date)
                    if days[day]?.contains(title) != true { days[day,default:[]].append(title) }
                }
            }
        }
        if days.isEmpty { return nil }
    }
}
