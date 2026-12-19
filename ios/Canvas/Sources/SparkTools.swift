#if DEBUG || PERSONAL_BETA
import Foundation
import EmberGuideCore

/// Use effective scored work only. Keep full precision until presentation.
struct SparkMath {
    struct Total { var earned = 0.0, possible = 0.0 }
    let plan:CourseWeights?
    let weights:[String:Double]
    var totals:[String:Total] = [:]
    var scores:[Int:Double] = [:]
    var provisional = false

    init(_ course:CanvasCourse) {
        plan = course.weights
        weights = plan?.values ?? (plan == nil ? ["all":100] : [:])
        for item in course.items {
            guard let grade = GradeContribution(item) else { continue }
            guard let key = key(item) else { provisional = true; continue }
            totals[key,default:Total()].earned += grade.score
            totals[key,default:Total()].possible += grade.points
            scores[item.id] = grade.score
        }
    }
    func key(_ item:WorkItem) -> String? {
        if plan == nil { return "all" }
        guard let id = plan?.assignments[String(item.id)], weights[id] != nil else { return nil }
        return id
    }
    func percent(_ values:[String:Total]? = nil) -> Double? {
        var sum = 0.0, active = 0.0
        for (key,total) in values ?? totals {
            guard total.possible > 0, let weight = weights[key],weight > 0 else { continue }
            sum += weight * total.earned / total.possible
            active += weight
        }
        let value = 100 * sum / active
        return active > 0 && value.isFinite ? value : nil
    }
    func projected(_ item:WorkItem, score:Double?) -> Double? {
        guard item.canAdjust,let key = key(item),
              (weights[key] ?? 0) > 0,let points = item.effectivePossible,points > 0,points.isFinite,
              item.adjustment != .ignored else { return nil }
        var values = totals
        if let prior = scores[item.id] {
            values[key,default:Total()].earned -= prior
            values[key,default:Total()].possible -= points
        }
        if let score {
            values[key,default:Total()].earned += score
            values[key,default:Total()].possible += points
        }
        return percent(values)
    }
    func impact(_ item:WorkItem) -> Double? {
        guard let current = percent() else { return nil }
        if scores[item.id] != nil { return projected(item,score:nil).map { current - $0 } }
        return projected(item,score:item.effectivePossible).map { $0 - current }
    }
    enum Goal:Equatable { case unavailable, impossible, points(Double) }
    func required(_ item:WorkItem,target:Double) -> Goal {
        guard (0...100).contains(target),let points = item.effectivePossible,
              let low = projected(item,score:0),let high = projected(item,score:points) else { return .unavailable }
        if low >= target { return .points(0) }
        guard high >= target,high > low else { return .impossible }
        return .points(min(points,ceil((target-low)/(high-low)*points*100 - 1e-8)/100))
    }
}

extension CanvasCourse {
    func categorizationItems(replace: Bool) -> [WorkItem] {
        items.filter { replace || weights?.assignments[String($0.id)] == nil }
    }
}

// The shared switch is represented by the presence of this device-local work list.
struct GradeCategorization: Codable, Equatable {
    var pending: [Int:Set<Int>] = [:]
    var generated: [Int:[String:String]] = [:]

    mutating func collect(from old:SchoolSnapshot, into current:SchoolSnapshot) {
        let prior = old.gradeValues
        let latest = current.gradeValues
        var next = [Int:Set<Int>]()
        for course in current.courses {
            guard let weights = course.weights, !(current.hiddenIDs ?? []).contains(course.id),
                  let previous = prior[course.id] else { continue }
            for (id,grade) in latest[course.id] ?? [:] {
                guard weights.assignments[String(id)] == nil,
                      previous[id] != grade || pending[course.id]?.contains(id) == true else { continue }
                next[course.id,default:[]].insert(id)
            }
        }
        pending = next
    }
}

extension PersonalStore {
    @MainActor func setAutomaticCategories(_ enabled:Bool, in snapshot:SchoolSnapshot) throws -> SchoolSnapshot {
        guard let login = try vault.load(), login.origin == snapshot.origin,
              login.account == snapshot.student.id else { throw SyncIssue.changed }
        var data = try restore(login)
        data.automaticCategories = enabled ? GradeCategorization() : nil
        try JSONEncoder().encode(data).write(to:file(login),options:protection(login))
        return data
    }

    // Merge into the latest snapshot after inference. Never replace a concurrent picker or family edit.
    @MainActor func categorize(_ choices:[Int:String], course:CanvasCourse, in snapshot:SchoolSnapshot,
                               automatic:Bool = false, suggested:Bool = false) throws -> SchoolSnapshot {
        guard let login = try vault.load(), login.origin == snapshot.origin,
              login.account == snapshot.student.id else { throw SyncIssue.changed }
        var data = try restore(login)
        guard let index = data.courses.firstIndex(where:{ $0.id == course.id }),
              !(data.hiddenIDs ?? []).contains(course.id),
              let original = course.weights, var weights = data.courses[index].weights,
              weights.categories == original.categories else { throw SyncIssue.changed }
        let valid = Set(weights.categories.map(\.id))
        let items = Set(data.courses[index].items.map(\.id))
        for (id,choice) in choices {
            let key = String(id)
            guard items.contains(id), choice.isEmpty || valid.contains(choice),
                  weights.assignments[key] == original.assignments[key] else { throw SyncIssue.changed }
            if automatic {
                guard data.automaticCategories?.pending[course.id]?.contains(id) == true,
                      weights.assignments[key] == nil else { throw SyncIssue.changed }
            }
            weights.assignments[key] = choice.isEmpty ? nil : choice
            data.automaticCategories?.pending[course.id]?.remove(id)
            data.automaticCategories?.generated[course.id,default:[:]][key] = automatic && !choice.isEmpty ? choice : nil
        }
        let previous = data
        data.courses[index].weights = weights
        data.recordActivity(from:previous,login:login,courseID:course.id,source:automatic || suggested ? .spark : .manual)
        try JSONEncoder().encode(data).write(to:file(login),options:protection(login))
        return data
    }
}

extension CourseWeights {
    var values: [String:Double]? {
        guard let values = WeightEditorDraft.parse(rows:categories.map {
            ($0.id,$0.name,$0.percent.replacingOccurrences(of:",",with:"."))
        }), values.count == categories.count,
        WeightEditorValidation.valid(rows:categories.map { ($0.name,values[$0.id] ?? -1) }) else { return nil }
        return values
    }

}
extension SparkLibrary {
    struct Block {
        let record:Record
        let minutes:Int
    }
    func tonight(minutes:Int,now:Date = Date()) -> [Block] {
        let end = Calendar.current.date(byAdding:.day,value:7,to:now) ?? now
        let candidates = records.filter { $0.pending && $0.assignment != nil }.sorted {
            func priority(_ row:Record) -> Double {
                let days = row.date.timeIntervalSince(now)/86400
                return (row.missing ? 50 : 0) + (days <= 1 ? 35 : row.date < end ? 15 : 0) + min(12,abs(row.impact))
            }
            return priority($0) == priority($1) ? $0.date < $1.date : priority($0) > priority($1)
        }
        var left = minutes
        return candidates.compactMap { row in
            guard left > 0 else { return nil }
            let duration = min(left,20)
            left -= duration
            return Block(record:row,minutes:duration)
        }
    }
    func agenda(now:Date,calendar:Calendar,yesterday:Bool) -> [Record] {
        guard let week = calendar.dateInterval(of:.weekOfYear,for:now),
              let prior = calendar.date(byAdding:.day,value:-1,to:now) else { return [] }
        let start = SchoolSnapshot.dayKey(yesterday ? prior : week.start,zone:calendar.timeZone)
        let end = SchoolSnapshot.dayKey(yesterday ? now : week.end,zone:calendar.timeZone)
        return records.filter { row in
            guard let day = row.day else { return false }
            return day >= start && day < end
        }.sorted { ($0.day ?? "",$0.course,$0.title) < ($1.day ?? "",$1.course,$1.title) }
    }
}

struct SparkNotice:Decodable {
    let id:Int
    let title:String
    let message:String?
    let posted_at:String?
    let published:Bool?
    let locked_for_user:Bool?
    let workflow_state:String?
    let delayed_post_at:String?
    func record(_ course:CanvasCourse,now:Date) -> SparkLibrary.Record? {
        guard id > 0,published != false,locked_for_user != true,
              workflow_state == nil || workflow_state == "active" || workflow_state == "published",
              let raw = posted_at,let posted = Self.parse(raw),posted <= now,
              now.timeIntervalSince(posted) < 14*86400 else { return nil }
        if let delay = delayed_post_at, (Self.parse(delay) ?? .distantFuture) > now { return nil }
        let body = CanvasInstructions.plain(message ?? "")
        let words = SparkQuery(title+" "+body)
        let warning = words.matches(["cancelled","canceled","postponed","rescheduled"]) ? " Possible schedule change." : ""
        return .init(courseID:course.id,course:course.info.name,title:title,
            facts:"Announcement posted \(posted.formatted()). Event date unverified."+warning,
            detail:String(body.prefix(3000)),priority:16,date:posted,material:true)
    }
    static func parse(_ value:String) -> Date? {
        let parser = ISO8601DateFormatter()
        if let result = parser.date(from:value) { return result }
        parser.formatOptions.insert(.withFractionalSeconds)
        return parser.date(from:value)
    }
}

extension PersonalStore {
    /// Session only. A partial response never falls back to previously authorized material.
    @MainActor func discover(_ snapshot:SchoolSnapshot,now:Date = Date()) async throws -> (rows:[SparkLibrary.Record],partial:Bool) {
        guard let login = try vault.load(),login.account == snapshot.student.id,login.origin == snapshot.origin else { throw SyncIssue.changed }
        let api = CanvasAPI(login:login,transport:transport)
        var rows:[SparkLibrary.Record] = []
        var partial = false
        var remaining = 24
        for course in snapshot.visibleSnapshot.courses where course.id > 0 {
            try Task.checkCancellation()
            guard try sparkLogin(for:snapshot,course:course.id).slot == login.slot else { throw SyncIssue.changed }
            do {
                let notices:[SparkNotice] = try await api.pages("/api/v1/courses/\(course.id)/discussion_topics",query:"only_announcements=true&per_page=30")
                rows += notices.compactMap { $0.record(course,now:now) }.sorted { $0.date > $1.date }.prefix(5)
            } catch { partial = true }
            try Task.checkCancellation()
            do {
                let modules = try await api.modules(course:course.id)
                guard try sparkLogin(for:snapshot,course:course.id).slot == login.slot else { throw SyncIssue.changed }
                var seen = Set<Int>()
                var visited = Set<String>()
                let blocked = Set(modules.flatMap { module in
                    (module.items ?? []).compactMap { item in
                        module.locked || item.locked || item.published == false ? item.page_url : nil
                    }
                })
                var count = 0
                let ranked = modules.filter { !$0.locked && $0.published != false }.reversed().sorted {
                    func distance(_ m:CourseModule) -> TimeInterval {
                        (m.items ?? []).compactMap { $0.assignment(in:course)?.due }.map { abs($0.timeIntervalSince(now)) }.min() ?? .infinity
                    }
                    return distance($0) < distance($1)
                }
                for module in ranked {
                    for item in module.items ?? [] where !item.locked && item.published != false {
                        guard ["Page","Discussion","Quiz","File"].contains(item.type),seen.insert(item.id).inserted else { continue }
                        if item.type == "File" && !item.title.lowercased().hasSuffix(".txt") { continue }
                        if let slug = item.page_url, !visited.insert(slug).inserted { continue }
                        if count >= 4 || remaining <= 0 { partial = true; break }
                        try Task.checkCancellation()
                        count += 1
                        remaining -= 1
                        do {
                            let text:String
                            var due:Date?
                            if item.type == "File" {
                                let (data,plain) = try await api.attachment(item,course:course.id)
                                guard plain,let content = String(data:data,encoding:.utf8) else { continue }
                                text = content
                            } else {
                                let lesson = try await api.lesson(item,course:course.id)
                                if let id = lesson.assignmentID {
                                    guard let work = course.items.first(where:{ $0.id == id && $0.published != false }) else { continue }
                                    due = work.due
                                }
                                text = lesson.text
                                for slug in lesson.links where !blocked.contains(slug) && visited.insert(slug).inserted {
                                    guard count < 4,remaining > 0 else { partial = true; break }
                                    try Task.checkCancellation()
                                    count += 1
                                    remaining -= 1
                                    let page = CourseModule.Item(id:0,position:nil,type:"Page",title:slug,published:true,content_id:nil,page_url:slug,content_details:nil,locked_for_user:nil)
                                    do {
                                        let linked = try await api.lesson(page,course:course.id)
                                        guard linked.assignmentID == nil,!linked.text.isEmpty else { continue }
                                        rows.append(.init(courseID:course.id,course:course.info.name,title:slug,
                                            facts:"Linked page from " + item.title + " · date unverified",
                                            detail:String(linked.text.prefix(5000)),priority:11,material:true))
                                    } catch { partial = true }
                                }
                            }
                            guard !text.isEmpty else { continue }
                            let timing = due.map { "Linked assignment due " + $0.formatted() } ?? "No confirmed date"
                            rows.append(.init(courseID:course.id,course:course.info.name,title:item.title,
                                facts:"\(item.type) · \(module.name) · \(timing)",detail:String(text.prefix(5000)),
                                priority:12,date:due ?? .distantPast,day:due.map { SchoolSnapshot.dayKey($0) },material:true))
                        } catch { partial = true }
                    }
                }
            } catch SyncIssue.changed { throw SyncIssue.changed }
              catch { partial = true }
            try Task.checkCancellation()
            guard try sparkLogin(for:snapshot,course:course.id).slot == login.slot else { throw SyncIssue.changed }
        }
        return (rows,partial)
    }
}

struct SparkCard {
    let source:SparkLibrary.Record
    let prompt:String
    let answer:String
    static func make(_ rows:[SparkLibrary.Record]) -> [SparkCard] {
        var cards = [SparkCard]()
        for row in rows where row.material && !row.facts.hasPrefix("Quiz") && !row.facts.hasPrefix("Announcement") {
            for sentence in row.detail.split(whereSeparator:{ ".!?\n".contains($0) }) {
                guard (20...260).contains(sentence.count),
                      let word = sentence.split(whereSeparator:{ !$0.isLetter }).filter({ $0.count >= 5 }).max(by:{ $0.count < $1.count }) else { continue }
                let line = String(sentence).trimmingCharacters(in:.whitespaces)
                cards.append(.init(source:row,prompt:line.replacingOccurrences(of:String(word),with:"_____",options:.caseInsensitive),answer:String(word)))
                if cards.count == 20 { return cards }
            }
        }
        return cards
    }
}

extension SparkLibrary {
    func withLesson(_ lesson:Record?) -> Self {
        var copy = self
        if var lesson {
            lesson.material = true
            copy.records.removeAll { $0.material && $0.courseID == lesson.courseID && $0.title == lesson.title }
            copy.records.insert(lesson,at:0)
        }
        return copy
    }
}

enum SparkPageLinks {
    // Never send an authenticated request to the embedded URL. Extract only a safe
    // slug and rebuild the course-scoped Canvas API request in CanvasAPI.lesson.
    static func extract(_ html:String,origin:String,course:Int) -> [String] {
        let source = String(html.prefix(100_000))
        guard let pattern = try? NSRegularExpression(pattern:#"(?i)<a\s[^>]*?\bhref\s*=\s*["']([^"']+)["']"#) else { return [] }
        let prefix = "/courses/\(course)/pages/"
        var pages:[String] = []
        for match in pattern.matches(in:source,range:NSRange(source.startIndex...,in:source)) {
            guard let range = Range(match.range(at:1),in:source) else { continue }
            let href = String(source[range])
            let path = href.hasPrefix(origin + "/") ? String(href.dropFirst(origin.count)) : href
            guard path.hasPrefix(prefix) else { continue }
            let slug = String(path.dropFirst(prefix.count))
            guard (1...180).contains(slug.utf8.count),slug.allSatisfy({ $0.isLetter || $0.isNumber || $0 == "-" || $0 == "_" }),
                  !pages.contains(slug) else { continue }
            pages.append(slug)
            if pages.count == 4 { break }
        }
        return pages
    }
}

extension SparkLibrary {
    /// Add exact scenarios only when the question gives a percentage. A letter
    /// alone is ambiguous because schools may use different grade boundaries.
    func scenarios(for question:String,school:SchoolSnapshot) -> Self {
        let query = SparkQuery(question)
        guard query.matches(["target","need","reach","goal","raise","bring","achieve"]),
              let pattern = try? NSRegularExpression(pattern:#"(?<![\d.\-])(\d{1,3}(?:\.\d+)?)\s*%"#) else { return self }
        let matches = pattern.matches(in:question,range:NSRange(question.startIndex...,in:question))
        guard matches.count == 1,let range = Range(matches[0].range(at:1),in:question),
              let target = Double(question[range]), (0...100).contains(target) else { return self }
        var result = self
        for course in school.visibleSnapshot.courses {
            let math = SparkMath(course)
            let wanted = course.items.filter { item in
                let title = SparkQuery.words(item.name)
                return !title.isEmpty && title.isSubset(of:query.tokens)
            }
            let ids = Set(wanted.map(\.id))
            for i in result.records.indices where result.records[i].courseID == course.id {
                let row = result.records[i]
                guard let id = row.assignment,ids.isEmpty ? row.pending : ids.contains(id),
                      let item = course.items.first(where:{ $0.id == id }),let possible = item.effectivePossible else { continue }
                let description:String
                switch math.required(item,target:target) {
                case .points(let value): description = "need \(value.formatted()) of \(possible.formatted()) points"
                case .impossible: description = "full credit alone is insufficient"
                case .unavailable: continue
                }
                result.records[i].facts = "For a \(target.formatted())% course estimate, changing only this score: \(description). " + (math.provisional ? "Provisional. " : "") + row.facts
                result.records[i].priority += 80
            }
        }
        return result
    }
}
#endif
