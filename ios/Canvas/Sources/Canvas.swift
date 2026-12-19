import CryptoKit
import Foundation
struct SparkEntry:Codable,Identifiable {
    var id = UUID()
    let question:String
    let answer:String
    var date = Date()
    var courses:Set<Int> = []
}
extension SparkEntry {
    static func followUp(_ turns:[SparkEntry]) throws -> String {
        // Pass only completed exchanges, never saved history or account metadata.
        let recent = turns.suffix(3).map {
            ["question":String($0.question.prefix(300)), "answer":String($0.answer.prefix(600))]
        }
        return String(decoding:try JSONEncoder().encode(recent),as:UTF8.self)
    }
}

#if DEBUG || PERSONAL_BETA
import EmberGuideCore
import Security

enum SyncIssue: String, Error {
    case school = "Enter only your school’s HTTPS address."
    case expired = "This token has expired. Replace it in Canvas settings."
    case denied = "Canvas rejected the token. Check the school and token."
    case forbidden = "Canvas did not allow access to these records."
    case busy = "Canvas is limiting requests. Try again later."
    case malformed = "Canvas returned incomplete or unexpected data."
    case storage = "Couldn’t access protected storage. Unlock the device and retry."
    case unsafe = "Stopped an unexpected Canvas link or redirect."
    case changed = "Account changed. Reconnect to continue."
    case offline = "Can’t reach Canvas. Check your connection."
}

struct Login: Codable {
    let origin: String
    let token: String
    let expiry: Date?
    let account: Int
    let slot: UUID
    var background: Bool? = nil
    var calendarURL:String? = nil
    func check() throws {
        if let expiry, expiry <= Date() { throw SyncIssue.expired }
        guard !token.isEmpty, token.utf8.allSatisfy({ (33...126).contains($0) }) else { throw SyncIssue.denied }
    }
}
protocol Vault {
    func load() throws -> Login?
    func save(_ login: Login?) throws
}
struct DeviceVault: Vault {
    private var key: [String:Any] {
        [kSecClass as String:kSecClassGenericPassword, kSecAttrService as String:"EmberGuide.personal.v1",
         kSecAttrAccount as String:"active", kSecUseDataProtectionKeychain as String:true]
    }
    func load() throws -> Login? {
        var query = key
        query[kSecReturnData as String] = true
        var value: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &value)
        if status == errSecItemNotFound { return nil }
        guard status == errSecSuccess, let data = value as? Data,
              let login = try? JSONDecoder().decode(Login.self, from: data) else { throw SyncIssue.storage }
        return login
    }
    func save(_ login: Login?) throws {
        guard let login else {
            let status = SecItemDelete(key as CFDictionary)
            guard status == errSecSuccess || status == errSecItemNotFound else { throw SyncIssue.storage }
            return
        }
        let values: [String:Any] = [kSecValueData as String:try JSONEncoder().encode(login),
            kSecAttrAccessible as String:login.background == true ? kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly : kSecAttrAccessibleWhenUnlockedThisDeviceOnly]
        var status = SecItemUpdate(key as CFDictionary, values as CFDictionary)
        if status == errSecItemNotFound {
            status = SecItemAdd(key.merging(values) { _,v in v } as CFDictionary, nil)
        }
        guard status == errSecSuccess else { throw SyncIssue.storage }
    }
}

struct Student: Codable { let id: Int; let name: String }
struct ClassInfo: Codable, Identifiable {
    struct NumberValue: Codable {
        let value: Double?
        init(from decoder: Decoder) throws {
            let box = try decoder.singleValueContainer()
            let n = (try? box.decode(Double.self)) ?? (try? box.decode(String.self)).flatMap { Double($0.trimmingCharacters(in:.whitespacesAndNewlines)) }
            value = n.flatMap { $0.isFinite ? $0 : nil }
        }
        func encode(to encoder: Encoder) throws {
            var box = encoder.singleValueContainer()
            try box.encode(value)
        }
    }
    struct Enrollment: Codable {
        struct Grades: Codable {
            let current_score: NumberValue?
            let current_grade: String?
        }
        let type: String?
        let course_id: Int?
        let user_id: Int?
        let enrollment_state: String?
        let computed_current_score: NumberValue?
        let computed_current_grade: String?
        let current_period_computed_current_score: NumberValue?
        let current_period_computed_current_grade: String?
        let grades: Grades?
        func matches(_ student: Int, course: Int) -> Bool {
            ["student","studentenrollment"].contains(type?.lowercased() ?? "") &&
            (user_id == nil || user_id == student) && (course_id == nil || course_id == course) &&
            (enrollment_state == nil || enrollment_state == "active")
        }
    }
    let id: Int
    var name: String
    let hide_final_grades: Bool?
    var enrollments: [Enrollment]?

    struct PublishedGrade {
        let score: Double?
        let letter: String?
        let source: String
        var percentage: String? {
            score.map { $0.formatted(.number.precision(.fractionLength(0...2))) + "%" }
        }
        var label: String { [percentage, letter].compactMap { $0 }.joined(separator:" · ") }
    }
    func grade(for student: Int) -> String? { publishedGrade(for:student)?.label }
    func publishedGrade(for student: Int) -> PublishedGrade? {
        guard hide_final_grades != true else { return nil }
        let entries = (enrollments ?? []).filter { $0.matches(student,course:id) }
        for period in [true,false] {
            for entry in entries {
                let score = period ? entry.current_period_computed_current_score?.value :
                    (entry.computed_current_score?.value ?? entry.grades?.current_score?.value)
                let raw = period ? entry.current_period_computed_current_grade :
                    (entry.computed_current_grade ?? entry.grades?.current_grade)
                let letter = raw?.trimmingCharacters(in:.whitespacesAndNewlines)
                let text = letter.flatMap { $0.isEmpty ? nil : $0 }
                if score != nil || text != nil {
                    return PublishedGrade(score:score,letter:text,source:period ? "Current period" : "Canvas")
                }
            }
        }
        return nil
    }
}
struct Mark: Codable {
    let graded_at: String?
    let grade: String?
    let score: Double?
    let excused: Bool?
    let submitted_at: String?
    let workflow_state: String?
    let missing: Bool?
    var late: Bool? = nil
}
/// Convert Canvas description fragments to inert, offline text. Never load attachments or URLs.
enum CanvasInstructions {
    private static let tokens = try! NSRegularExpression(
        pattern: #"(?is)<!--.*?(?:-->|$)|</?[a-z][a-z0-9:-]*(?:[^<>"']|"[^"]*"|'[^']*')*>|&(?:#[0-9]{1,8}|#x[0-9a-f]{1,6}|[a-z]{2,12});"#)
    private static let entities = ["amp":"&", "lt":"<", "gt":">", "quot":"\"", "apos":"'", "nbsp":" ",
        "ndash":"–", "mdash":"—", "rsquo":"’", "lsquo":"‘", "ldquo":"“", "rdquo":"”", "hellip":"…", "bull":"•"]
    private static func decode(_ token: String) -> String {
        let key = String(token.dropFirst().dropLast())
        if let replacement = entities[key] { return replacement }
        guard key.first == "#" else { return token }
        let hex = key.lowercased().hasPrefix("#x")
        guard let value = UInt32(key.dropFirst(hex ? 2 : 1), radix:hex ? 16 : 10),
              value >= 32, let scalar = UnicodeScalar(value) else { return "" }
        return String(scalar)
    }
    static func plain(_ html: String) -> String {
        let source = String(html.prefix(100_001))
        var result = "", hidden: String?
        var cursor = source.startIndex
        func appendText(_ text: Substring) {
            for character in text {
                if character.isWhitespace {
                    if result.last?.isWhitespace == false { result.append(" ") }
                } else { result.append(character) }
            }
        }
        for match in tokens.matches(in:source,range:NSRange(source.startIndex...,in:source)) {
            guard let range = Range(match.range,in:source) else { continue }
            if hidden == nil { appendText(source[cursor..<range.lowerBound]) }
            cursor = range.upperBound
            let token = String(source[range])
            if token.hasPrefix("<!--") { continue }
            if token.first == "&" {
                if hidden == nil { appendText(decode(token)[...]) }
                continue
            }
            let closing = token.hasPrefix("</")
            let tag = token.dropFirst(closing ? 2 : 1).prefix { $0.isLetter || $0.isNumber || $0 == "-" || $0 == ":" }.lowercased()
            if let blocked = hidden {
                if closing && tag == blocked { hidden = nil }
                continue
            }
            switch tag {
            case "script","style","noscript","template","iframe":
                if !closing {
                    if tag == "iframe" { result += " [Embedded content] " }
                    hidden = tag
                }
            case "img": result += " [Image] "
            case "br": result += "\n"
            case "li": if !closing { result += "\n• " }
            case "h1","h2","h3","h4","h5","h6": result += closing ? "\n\n" : "\n\n## "
            case "p","div","section","blockquote","ul","ol","tr","pre","hr": result += "\n\n"
            case "td","th": if closing { result += "\n" }
            default: break
            }
        }
        if hidden == nil { appendText(source[cursor...]) }
        let cleaned = result.components(separatedBy:"\n").map { $0.trimmingCharacters(in:.whitespaces) }
            .joined(separator:"\n").trimmingCharacters(in:.whitespacesAndNewlines)
            .replacingOccurrences(of:"\n{3,}",with:"\n\n",options:.regularExpression)
        if cleaned.count > 20_000 || source.count > 100_000 {
            return String(cleaned.prefix(20_000)) + "\n\n… See Canvas for the rest."
        }
        return cleaned
    }
}

enum GradeAdjustment: Codable, Equatable {
    case ignored
    case score(Double)
}

/// Keep the original Canvas values even when a class or assignment temporarily disappears.
struct LocalGrade: Codable {
    let score: Double?
    let possible: Double?
    let gradedAt: String?
    let change: GradeAdjustment

    init(_ item:WorkItem, change:GradeAdjustment) {
        score = item.submission?.score
        possible = item.points_possible
        gradedAt = item.submission?.graded_at
        self.change = change
    }
    func matches(_ item:WorkItem) -> Bool {
        score == item.submission?.score && possible == item.points_possible && gradedAt == item.submission?.graded_at
    }
}

struct WorkItem: Codable, Identifiable {
    // Local decisions come exclusively from the account snapshot, never from a network row.
    private enum CodingKeys: String,CodingKey {
        case locked_for_user,description,instructions,id,name,due_at,points_possible,submission,omit_from_final_grade,published
    }
    var adjustment:GradeAdjustment? = nil
    var effectiveScore:Double? {
        switch adjustment {
        case .ignored: return nil
        case .score(let value): return value
        case nil: return submission?.score
        }
    }
    var canAdjust:Bool {
        published != false && omit_from_final_grade != true && submission?.excused != true && (points_possible ?? 0) > 0
    }

    let locked_for_user: Bool?
    private var description: String?
    private(set) var instructions: String?

    func preparedForDashboard() -> Self {
        var copy = self
        // A submission lock can coexist with a published description and score.
        copy.instructions = description.map(CanvasInstructions.plain)
        copy.description = nil
        return copy
    }

    let id: Int
    let name: String
    let due_at: String?
    let points_possible: Double?
    let submission: Mark?
    let omit_from_final_grade: Bool?
    let published: Bool?
    var due: Date? {
        guard let due_at else { return nil }
        let parser = ISO8601DateFormatter()
        if let date = parser.date(from: due_at) { return date }
        parser.formatOptions.insert(.withFractionalSeconds)
        return parser.date(from: due_at)
    }
    var pending: Bool {
        guard let submission else { return true }
        return submission.excused != true && submission.score == nil && submission.submitted_at == nil &&
            !["submitted","graded","pending_review"].contains(submission.workflow_state ?? "")
    }
}
struct LocalAssignment:Codable,Identifiable,Equatable {
    var id = Int.random(in: -2_000_000_000 ... -1)
    let course:Int
    var title = ""
    var due = Date()
    var points:Double = 10
    var score:Double?
    var completed = false
    var graded:Date?
    var valid:Bool {
        id < 0 && !title.trimmingCharacters(in:.whitespacesAndNewlines).isEmpty && title.count <= 140 &&
        points > 0 && points <= 99999 && (score.map { $0 >= 0 && $0 <= 99999 } ?? true)
    }
}
extension WorkItem {
    init(local:LocalAssignment) {
        id = local.id
        name = local.title
        locked_for_user = false
        description = nil
        instructions = nil
        let iso = ISO8601DateFormatter()
        due_at = iso.string(from:local.due)
        points_possible = local.points
        submission = Mark(graded_at:local.graded.map { iso.string(from:$0) },grade:nil,score:local.score,
            excused:false,submitted_at:nil,workflow_state:local.completed ? "submitted" : nil,missing:false)
        omit_from_final_grade = false
        published = true
    }
}
/// Scored extra credit adds earned points but has no standalone percentage.
struct GradeContribution: Identifiable {
    let item: WorkItem
    let score: Double
    let points: Double
    var id: Int { item.id }

    init?(_ item: WorkItem) {
        guard item.omit_from_final_grade != true, item.published != false,
              item.submission?.excused != true,
              let score = item.effectiveScore, score.isFinite,
              let points = item.points_possible, points >= 0, points.isFinite,
              points == 0 || (score / points * 1000).isFinite else { return nil }
        self.item = item
        self.score = score
        self.points = points
    }
}

struct CourseGrade: Identifiable {
    let course: ClassInfo
    let item: WorkItem
    let score: Double
    let points: Double
    let graded: Date?
    var id: String { "\(course.id):\(item.id)" }
    var percent: Double { score / points * 100 }
    var needsReview: Bool { percent < 70 }
    var label: String {
        let rounded = (percent * 10).rounded() / 10
        return needsReview && rounded >= 70 ? "<70%" : rounded.formatted(.number.precision(.fractionLength(0...1))) + "%"
    }
    init?(_ info: ClassInfo, _ item: WorkItem) {
        guard let contribution = GradeContribution(item), contribution.points > 0 else { return nil }
        self.course = info
        self.item = item
        self.score = contribution.score
        self.points = contribution.points
        if let raw = item.submission?.graded_at {
            let parser = ISO8601DateFormatter()
            let plain = parser.date(from:raw)
            parser.formatOptions.insert(.withFractionalSeconds)
            graded = plain ?? parser.date(from:raw)
        } else { graded = nil }
    }
}
extension Array where Element == CourseGrade {
    func history(at now: Date, days: Int?, query: String = "") -> [CourseGrade] {
        let cutoff = days.map { now.addingTimeInterval(-Double($0) * 86400) }
        let term = query.trimmingCharacters(in:.whitespacesAndNewlines)
        return filter { grade in
            if let date = grade.graded {
                if date > now || date < (cutoff ?? .distantPast) { return false }
            } else if cutoff != nil { return false }
            return term.isEmpty || grade.course.name.localizedCaseInsensitiveContains(term)
                || grade.item.name.localizedCaseInsensitiveContains(term)
        }
    }
}
struct CanvasReviewStamp: Codable {
    let score: Double
    let points: Double
    let date: Date
    func matches(_ grade: CourseGrade) -> Bool { score == grade.score && points == grade.points }
}
struct CourseWeights: Codable, Equatable {
    struct Category: Codable, Identifiable, Equatable {
        var id = UUID().uuidString
        var name = ""
        var percent = ""
    }
    var categories: [Category] = []
    var assignments: [String:String] = [:]
}
struct CanvasCourse: Codable, Identifiable {
    var weights: CourseWeights? = nil
    var info: ClassInfo
    var items: [WorkItem]
    var adjusted:Bool { items.contains { $0.adjustment != nil || ($0.id < 0 && $0.submission?.score != nil) } }
    var id: Int { info.id }
    // Match the Ruby grade editor without changing sync or calculation order.
    var newestAssignments: [WorkItem] {
        let plain = ISO8601DateFormatter()
        let fractional = ISO8601DateFormatter()
        fractional.formatOptions.insert(.withFractionalSeconds)
        func date(_ raw: String?) -> Date? {
            guard let raw else { return nil }
            return plain.date(from: raw) ?? fractional.date(from: raw)
        }
        return items.map { item in
            (item: item, date: date(item.submission?.graded_at) ?? date(item.due_at) ?? .distantPast)
        }.sorted { lhs, rhs in
            let ignored = lhs.item.adjustment == .ignored
            if ignored != (rhs.item.adjustment == .ignored) { return !ignored }
            if lhs.date != rhs.date { return lhs.date > rhs.date }
            return lhs.item.name > rhs.item.name
        }.map(\.item)
    }

    func displayGrade(for student: Int) -> ClassInfo.PublishedGrade? {
        if !adjusted, let grade = info.publishedGrade(for:student) { return grade }
        guard id < 0 || info.enrollments?.contains(where:{ $0.matches(student,course:id) }) == true else { return nil }
        var earned = 0.0, possible = 0.0
        for item in items {
            guard let grade = GradeContribution(item) else { continue }
            earned += grade.score
            possible += grade.points
        }
        guard possible > 0, possible.isFinite else { return nil }
        let percent = earned / possible * 100
        guard percent.isFinite else { return nil }
        return ClassInfo.PublishedGrade(score:percent,letter:nil,source:id < 0 ? "Local class" : (adjusted ? "Adjusted · points" : "Points estimate"))
    }
}
extension CourseWeights {
    func result(_ course:CanvasCourse) -> ClassInfo.PublishedGrade? {
        guard let values else { return nil }
        let rows = course.items.compactMap { item -> (String?,Double,Double)? in
            guard let grade = GradeContribution(item) else { return nil }
            return (assignments[String(item.id)],grade.score,grade.points)
        }
        guard let percent = WeightedCoursePreview.percent(rows:rows,weights:values), percent.isFinite else { return nil }
        let partial = rows.contains { row in row.0.flatMap { values[$0] } == nil }
        return .init(score:percent,letter:nil,source:(course.adjusted ? "Adjusted · " : "") + (partial ? "Weighted · provisional" : "Weighted"))
    }
}

extension CanvasCourse {
    func previewPercent(_ grades:[GradeContribution], edits:[Int:Double]) -> Double? {
        if let plan = weights {
            guard let weights = plan.values else { return nil }
            let rows = grades.map { grade in
                (plan.assignments[String(grade.item.id)], edits[grade.item.id] ?? grade.score, grade.points)
            }
            return WeightedCoursePreview.percent(rows:rows,weights:weights)
        }
        return GradeReplacementPreview.percent(rows:grades.map { ($0.item.id,$0.score,$0.points) },edits:edits)
    }


    func homeGrade(for student:Int) -> ClassInfo.PublishedGrade? {
        if let weights { return weights.result(self) }
        return displayGrade(for:student)
    }
}

struct AlertOptions: Codable, Equatable {
    var grades = false
    var comments = false
    var inbox:Bool? = nil
    var fetchComments:Bool { comments || inbox == true }
    var enabled: Bool { grades || comments }
}
struct CanvasAlert: Equatable {
    let target: UUID
    let title: String
    let body: String

    static func snippet(_ body: String) -> String {
        let text = body.split(whereSeparator: { $0.isWhitespace }).joined(separator: " ")
        guard !text.isEmpty else { return "Comment without text. Tap to view feedback." }
        let preview = text.prefix(120)
        return String(preview) + (preview.endIndex == text.endIndex ? "" : "…")
    }
}

extension WorkItem {
    var postedGrade: String? {
        let grade = submission?.grade?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        guard let score = submission?.score else { return grade.isEmpty ? nil : grade }
        var result = score.formatted()
        if let points = points_possible, points > 0 { result += "/" + points.formatted() }
        if !grade.isEmpty && Double(grade) != score { result += " · " + grade }
        return result
    }
}

struct GradeUpdate:Codable,Identifiable {
    var id = UUID()
    let course:Int
    let assignment:Int
    let before:String?
    let after:String
    let detected:Date
    private func label(_ raw:String) -> String {
        if raw.hasPrefix("score-"), let score = Double(raw.dropFirst(6)) { return score.formatted() }
        return String(raw.dropFirst(6))
    }
    var summary:String {
        if let before { return label(before) + " → " + label(after) }
        return "Posted · " + label(after)
    }
}
struct FeedbackMark: Codable, Equatable {
    let time: Date
    let unread: Bool
}

struct FeedbackLedger: Codable, Equatable {
    let owner: String
    var marks: [String:FeedbackMark] = [:]

    mutating func merge(_ remote: [String:FeedbackMark]) {
        marks.merge(remote) { local, other in
            // Break identical timestamps consistently, preserving the unread reminder.
            if local.time == other.time { return local.unread ? local : other }
            return local.time > other.time ? local : other
        }
    }

    mutating func set(_ message:FeedbackMessage, unread:Bool, now:Date = Date()) {
        let key = message.statusKey
        let time = max(now, marks[key]?.time.addingTimeInterval(0.001) ?? now)
        marks[key] = FeedbackMark(time:time,unread:unread)
    }
}

extension FeedbackMessage {
    var statusKey:String {
        SHA256.hash(data:Data("\(courseID):\(assignmentID):\(commentID)".utf8))
            .prefix(16).map { String(format:"%02x",$0) }.joined()
    }
}

extension SchoolSnapshot {
    mutating func applyFeedbackMarks() {
        guard var ledger = feedbackLedger, var rows = messages else { return }
        for index in rows.indices {
            let key = rows[index].statusKey
            if let mark = ledger.marks[key] {
                rows[index].unread = mark.unread
            } else if rows[index].unread {
                // Seed new comments for devices whose first Canvas fetch treats them as historical.
                // Any explicit decision takes precedence, even after an offline refresh.
                ledger.marks[key] = FeedbackMark(time:Date(timeIntervalSince1970:0),unread:true)
            }
        }
        feedbackLedger = ledger
        messages = rows
    }
}

struct FeedbackMessage: Codable, Identifiable {
    var id = UUID()
    let commentID:Int
    let courseID:Int
    let assignmentID:Int
    let body:String
    let date:String
    var unread = true
}
struct CourseModule:Decodable,Identifiable {
    struct Item:Decodable,Identifiable {
        struct Details:Decodable { let locked_for_user:Bool? }
        let id:Int
        let position:Int?
        let type:String
        let title:String
        let published:Bool?
        let content_id:Int?
        let page_url:String?
        let content_details:Details?
        let locked_for_user:Bool?
        var locked:Bool { locked_for_user == true || content_details?.locked_for_user == true }
        func assignment(in course:CanvasCourse, includeLocked:Bool = false) -> WorkItem? {
            guard type == "Assignment", published != false, let content_id, content_id > 0,
                  let work = course.items.first(where: { $0.id == content_id && $0.published != false }),
                  includeLocked || (!locked && work.locked_for_user != true) else { return nil }
            return work
        }
    }
    let id:Int
    let name:String
    let position:Int?
    let published:Bool?
    let state:String?
    let unlock_at:String?
    let items_count:Int?
    var items:[Item]?
    var locked:Bool {
        if state == "locked" { return true }
        guard let unlock_at else { return false }
        let iso = ISO8601DateFormatter()
        let date = iso.date(from:unlock_at)
        iso.formatOptions.insert(.withFractionalSeconds)
        return (date ?? iso.date(from:unlock_at) ?? .distantFuture) > Date()
    }
}
extension CanvasAPI {
    struct Lesson {
        let text:String
        let assignmentID:Int?
        var links:[String] = []
    }
    func attachment(_ item:CourseModule.Item,course:Int) async throws -> (Data,Bool) {
        struct Metadata:Decodable {
            let id:Int
            let url:String?
            let size:Int?
            let locked_for_user:Bool?
            let hidden_for_user:Bool?
            let type:String?
            enum CodingKeys:String,CodingKey {
                case id,url,size,locked_for_user,hidden_for_user
                case type = "content-type"
            }
        }
        guard course > 0,item.type == "File",item.published != false,!item.locked,
              let id = item.content_id,id > 0 else { throw SyncIssue.forbidden }
        let path = "/api/v1/courses/\(course)/files/\(id)"
        guard let url = URL(string:login.origin + path) else { throw SyncIssue.unsafe }
        let (file,_):(Metadata,String?) = try await get(url,path:path)
        guard file.id == id,file.locked_for_user != true,file.hidden_for_user != true else { throw SyncIssue.forbidden }
        guard let type = file.type?.lowercased().components(separatedBy:";").first,
              ["text/plain","image/png","image/jpeg"].contains(type) else { throw SyncIssue.malformed }
        let text = type == "text/plain"
        let limit = text ? 262144 : 8388608
        guard let size = file.size, (1...limit).contains(size),
              let raw = file.url,let c = URLComponents(string:raw),c.scheme == "https",
              c.host?.lowercased() == url.host?.lowercased(),(c.port ?? 443) == (url.port ?? 443),
              c.user == nil,c.password == nil,c.fragment == nil,
              c.path == "/files/\(id)/download" || c.path == "/courses/\(course)/files/\(id)/download",
              !raw.contains(login.token),let link = c.url else { throw SyncIssue.unsafe }
        // Only use the download URL's own authorization. Never attach a Canvas token.
        var request = URLRequest(url:link)
        request.setValue(type,forHTTPHeaderField:"Accept")
        let (data,response) = try await transport.send(request)
        try Task.checkCancellation()
        guard response.statusCode == 200,response.url == link,data.count == size,
              response.mimeType == nil || response.mimeType == type || response.mimeType == "application/octet-stream"
        else { throw SyncIssue.malformed }
        return (data,text)
    }
    func lesson(_ item:CourseModule.Item,course:Int) async throws -> Lesson {
        struct Record:Decodable {
            let published:Bool?
            let locked_for_user:Bool?
            let assignment_id:Int?
            let body:String?
            let description:String?
            let message:String?
        }
        guard course > 0, !item.locked, item.published != false else { throw SyncIssue.forbidden }
        var path = "/api/v1/courses/\(course)/"
        switch item.type {
        case "Page":
            guard let slug = item.page_url, !slug.isEmpty, slug != ".",slug != "..",
                  !slug.contains("/"),!slug.contains("\\"),!slug.contains("%"),
                  let escaped = slug.addingPercentEncoding(withAllowedCharacters:.alphanumerics.union(CharacterSet(charactersIn:"-._~"))) else { throw SyncIssue.unsafe }
            path += "pages/" + escaped
        case "Quiz","Discussion":
            guard let id = item.content_id, id > 0 else { throw SyncIssue.malformed }
            path += (item.type == "Quiz" ? "quizzes/" : "discussion_topics/") + String(id)
        default: throw SyncIssue.malformed
        }
        guard let url = URL(string:login.origin + path) else { throw SyncIssue.unsafe }
        let (record,_):(Record,String?) = try await get(url,path:path)
        guard record.published != false,record.locked_for_user != true else { throw SyncIssue.forbidden }
        let html = item.type == "Quiz" ? record.description : (item.type == "Page" ? record.body : record.message)
        return Lesson(text:CanvasInstructions.plain(html ?? ""),assignmentID:record.assignment_id.flatMap { $0 > 0 ? $0 : nil },
                      links:SparkPageLinks.extract(html ?? "",origin:login.origin,course:course))
    }
    func modules(course:Int) async throws -> [CourseModule] {
        guard course > 0 else { throw SyncIssue.malformed }
        let path = "/api/v1/courses/\(course)/modules"
        let response:[CourseModule] = try await pages(path,query:"include%5B%5D=items&include%5B%5D=content_details&per_page=100")
        var result = [CourseModule]()
        var seen = Set<Int>()
        for var module in response where module.published != false {
            try Task.checkCancellation()
            guard module.id > 0, seen.insert(module.id).inserted else { continue }
            if module.locked { module.items = [] }
            else {
                if module.items == nil || (module.items?.count ?? 0) < (module.items_count ?? 0) {
                    module.items = try await pages(path+"/\(module.id)/items",query:"include%5B%5D=content_details&per_page=100")
                }
                var ids = Set<Int>()
                module.items = module.items?.filter { $0.published != false && ids.insert($0.id).inserted }
                    .sorted { ($0.position ?? 0) < ($1.position ?? 0) }
            }
            result.append(module)
        }
        return result.sorted { ($0.position ?? 0) < ($1.position ?? 0) }
    }
}
struct SubmissionFeedback: Decodable {
    struct Comment: Decodable { let id:Int; let author_id:Int?; let comment:String?; let created_at:String? }
    let assignment_id:Int
    let user_id:Int
    let submission_comments:[Comment]?
}
struct SchoolTerm:Codable,Equatable {
    var start:String
    var end:String
    var overrides:[String:Bool] = [:]

    static func date(_ day:String) -> Date? {
        let parser = DateFormatter()
        parser.calendar = Calendar(identifier:.gregorian)
        parser.locale = Locale(identifier:"en_US_POSIX")
        parser.timeZone = .current
        parser.dateFormat = "yyyy-MM-dd"
        guard let value = parser.date(from:day), parser.string(from:value) == day else { return nil }
        return value
    }

    var schoolDays:[String]? {
        let cal = Calendar(identifier:.gregorian)
        guard var day = Self.date(start), let last = Self.date(end),
              let span = cal.dateComponents([.day],from:day,to:last).day, (0...550).contains(span) else { return nil }
        var days = [String]()
        for _ in 0...span {
            let key = SchoolSnapshot.dayKey(day)
            if overrides[key] ?? (2...6).contains(cal.component(.weekday,from:day)) { days.append(key) }
            guard let next = cal.date(byAdding:.day,value:1,to:day) else { return nil }
            day = next
        }
        return days
    }
    func progress(on date:Date, counts:[String:Int]) -> (completed:Int,total:Int,clear:Int) {
        let days = schoolDays ?? []
        let today = SchoolSnapshot.dayKey(date)
        let consecutive = days.reversed().drop(while:{ $0 > today }).prefix(while:{ counts[$0] == 0 })
        return (days.filter { $0 < today }.count,days.count,consecutive.count)
    }
}
struct BadgeGroup:Identifiable {
    struct Badge:Identifiable {
        let id:String
        let goal:Int
        let name:String
    }
    let id:String
    let title:String
    let symbol:String
    let current:Int
    let badges:[Badge]
    let note:String?
    init(_ key:String,_ title:String,_ symbol:String,_ current:Int,_ goals:[(Int,String)],note:String? = nil) {
        self.id = key
        self.title = title
        self.symbol = symbol
        self.current = current
        self.note = note
        badges = goals.map { Badge(id:"\(key)-\($0.0)",goal:$0.0,name:$0.1) }
    }
}

extension SchoolSnapshot {
    func badgeGroups(on date:Date) -> [BadgeGroup] {
        let rows = achievementRows
        let submissions = rows.map { item -> (Int?,Bool,Bool,Bool,Bool) in
            let mark = item.submission
            let submitted = mark?.submitted_at != nil || ["submitted","graded"].contains(mark?.workflow_state ?? "")
            return (item.due.map { Int($0.timeIntervalSince1970) },mark?.excused == true,submitted,
                    mark?.late == true,mark?.missing == true)
        }
        let parser = ISO8601DateFormatter()
        let fractional = ISO8601DateFormatter()
        fractional.formatOptions.insert(.withFractionalSeconds)
        let grades = rows.map { item -> (Int?,Int?,Bool,Bool,Double?,Double?) in
            let mark = item.submission
            let graded = mark?.graded_at.flatMap { parser.date(from:$0) ?? fractional.date(from:$0) }
            return (graded.map { Int($0.timeIntervalSince1970) },item.due.map { Int($0.timeIntervalSince1970) },
                    mark?.excused == true,item.omit_from_final_grade == true,mark?.score,item.points_possible)
        }
        let scores = AchievementGrades.indices(grades).compactMap { index -> (Double,Double)? in
            guard let earned = grades[index].4, let possible = grades[index].5 else { return nil }
            return (earned,possible)
        }
        var groups = [
            BadgeGroup("on_time","On-Time Run","checkmark.seal",OnTimeStreak.length(submissions),
                [(5,"On the Dot"),(10,"Clockwork Kid"),(25,"Deadline Ninja"),(50,"Time Lord")]),
            BadgeGroup("strong_scores","Strong Score Streak","flame.fill",ScoreStreak.count(scores,threshold:Double(scoreTarget ?? 80)),
                [(5,"Spark Starter"),(10,"On Fire"),(20,"Meteor Shower"),(30,"Supernova")]),
            BadgeGroup("graded_assignments","Work Completed","checkmark.circle.fill",scores.count,
                [(25,"Quest Accepted"),(50,"Quest Collector"),(100,"Century Club"),(200,"Legend of the Backpack")])
        ]
        if let term {
            let progress = term.progress(on:date,counts:missingDays ?? [:])
            groups.insert(BadgeGroup("no_missing","Clear Slate","checkmark.shield",progress.clear,
                [(5,"Fresh Start"),(10,"Neat Streak"),(20,"Clean Sweep"),(30,"Slate Champion")],
                note:"Consecutive school days without missing Canvas work. A day without a sync breaks the streak."),at:1)
            groups.append(BadgeGroup("school_year","School Year Journey (%)","graduationcap",
                progress.completed * 100 / max(progress.total,1),
                [(25,"Off to Adventure"),(50,"Halfway Hero"),(75,"Final Stretch"),(100,"School Year Conqueror")],
                note:"\(progress.completed) of \(progress.total) school days completed before today."))
        }
        return groups
    }
    mutating func recordBadges(on date:Date) {
        var history = earnedBadges ?? [:]
        for group in badgeGroups(on:date) {
            for badge in group.badges where group.current >= badge.goal && history[badge.id] == nil {
                history[badge.id] = Self.dayKey(date)
            }
        }
        earnedBadges = history
    }
}

struct SchoolSnapshot: Codable {
    var activity: [GradeActivity]? = nil
    var automaticCategories:GradeCategorization? = nil
    var earnedBadges:[String:String]? = nil
    var term:SchoolTerm? = nil
    var missingDays:[String:Int]? = nil
    mutating func recordDay() {
        let visible = visibleSnapshot
        guard visible.courses.contains(where:{ $0.id > 0 && $0.items.contains(where:{ $0.id > 0 }) }) else { return }
        var counts = missingDays ?? [:]
        counts[Self.dayKey(updated)] = visible.achievementRows.filter {
            $0.submission?.excused != true && $0.submission?.missing == true
        }.count
        if counts.count > 551 {
            for key in counts.keys.sorted().dropLast(551) { counts[key] = nil }
        }
        missingDays = counts
    }
    var alerts: AlertOptions? = nil
    var feedback: [Int:Set<Int>]? = nil
    var feedbackLedger: FeedbackLedger? = nil
    var unavailableFeedback: Bool? = nil
    var seenGrades: [Int:Set<Int>]? = nil
    var messages:[FeedbackMessage]? = nil
    var scoreTarget:Int? = nil
    var achievementRows:[WorkItem] {
        visibleSnapshot.courses.flatMap(\.items).filter { $0.id > 0 && $0.locked_for_user != true && $0.published != false }
    }
    var gradeUpdates:[GradeUpdate]? = nil
    var lastGrades:[Int:[Int:String]]? = nil
    var gradeValues:[Int:[Int:String]] {
        var result = [Int:[Int:String]]()
        for course in courses {
            var scores = [Int:String]()
            for item in course.items {
                guard item.id > 0, item.locked_for_user != true, let mark = item.submission, mark.excused != true else { continue }
                if let score = mark.score { scores[item.id] = "score-\(score)" }
                else if let grade = mark.grade, !grade.isEmpty { scores[item.id] = "grade-"+grade }
            }
            result[course.id] = scores
        }
        return result
    }
    var gradeIDs: [Int:Set<Int>] {
        gradeValues.mapValues { Set($0.keys) }
    }
    mutating func detectChanges(from previous:SchoolSnapshot, fetched:[Int:[FeedbackMessage]]) -> [CanvasAlert] {
        let options = previous.alerts ?? AlertOptions()
        alerts = options
        var changes = [CanvasAlert]()
        var knownGrades = previous.seenGrades ?? [:]
        var knownComments = previous.feedback ?? [:]
        let hidden = Set(previous.hiddenIDs ?? [])
        let values = gradeValues
        var updates = [GradeUpdate]()
        var history = previous.lastGrades ?? [:]
        let scores = values.mapValues { Set($0.keys) }
        for course in courses {
            let id = course.id
            let name = previous.classNames?[id] ?? course.info.name
            if options.grades, let current = scores[id] {
                if !hidden.contains(id), let old = knownGrades[id] {
                    for item in current.sorted() {
                        guard let next = values[id]?[item] else { continue }
                        let prior = history[id]?[item]
                        guard !old.contains(item) || (prior != nil && prior != next) else { continue }
                        let update = GradeUpdate(course:id,assignment:item,before:prior,after:next,detected:updated)
                        updates.append(update)
                        if let work = course.items.first(where: { $0.id == item }), let grade = work.postedGrade {
                            changes.append(CanvasAlert(target:update.id, title:name + " · " + grade, body:work.name))
                        }
                    }
                }
                knownGrades[id,default:[]].formUnion(current)
                history[id,default:[:]].merge(values[id] ?? [:]) { _,new in new }
            }
            if options.fetchComments, let current = fetched[id] {
                if options.comments, !hidden.contains(id), let old = knownComments[id] {
                    for message in current where !old.contains(message.commentID) {
                        guard let work = course.items.first(where: { $0.id == message.assignmentID }) else { continue }
                        changes.append(CanvasAlert(target:message.id, title:name + " · " + work.name,
                                                   body:CanvasAlert.snippet(message.body)))
                    }
                }
                knownComments[id,default:[]].formUnion(current.map(\.commentID))
            }
        }
        let available = Set(courses.filter { !hidden.contains($0.id) }.flatMap { course in
            course.items.filter { $0.locked_for_user != true }.map { "\(course.id):\($0.id)" }
        })
        gradeUpdates = options.grades ? Array((updates + (previous.gradeUpdates ?? [])).filter {
            available.contains("\($0.course):\($0.assignment)")
        }.prefix(50)) : nil
        lastGrades = options.grades ? history : nil
        seenGrades = options.grades ? knownGrades : nil
        feedback = options.fetchComments ? knownComments : nil
        unavailableFeedback = options.fetchComments && courses.contains { !hidden.contains($0.id) && fetched[$0.id] == nil }
        return changes
    }

    let origin: String
    let student: Student
    var courses: [CanvasCourse]
    let updated: Date
    var reviews: [String:CanvasReviewStamp]? = nil
    var localGrades:[String:LocalGrade]? = nil

    mutating func reconcileGrades() {
        guard var saved = localGrades, !saved.isEmpty else { return }
        for c in courses.indices {
            let courseID = courses[c].id
            for i in courses[c].items.indices {
                let item = courses[c].items[i]
                let key = "\(courseID):\(item.id)"
                guard let edit = saved[key] else { continue }
                if edit.matches(item) {
                    courses[c].items[i].adjustment = edit.change
                } else {
                    saved[key] = nil
                }
            }
        }
        localGrades = saved.isEmpty ? nil : saved
    }
    var hiddenIDs: [Int]? = nil
    var classNames: [Int:String]? = nil
    var localWork:[Int:LocalAssignment]? = nil
    var feedUpdated:Date? = nil
    var feedFailed:Bool? = nil
    var importedDays:[String:[String]]? = nil
    var schoolDates:[String:String]? = nil
    static func dayKey(_ date:Date, zone:TimeZone = .current) -> String {
        var cal = Calendar(identifier:.gregorian)
        cal.timeZone = zone
        return String(format:"%04d-%02d-%02d",cal.component(.year,from:date),cal.component(.month,from:date),cal.component(.day,from:date))
    }
    var classOrder: [Int]? = nil

    var orderedClasses: [CanvasCourse] {
        guard let order = classOrder, !order.isEmpty else { return courses }
        var remaining = Dictionary(courses.map { ($0.id,$0) },uniquingKeysWith:{ first,_ in first })
        let sorted = order.compactMap { remaining.removeValue(forKey:$0) }
        return sorted + courses.filter { remaining[$0.id] != nil }
    }
    var visibleSnapshot: SchoolSnapshot {
        let excluded = Set(hiddenIDs ?? [])
        var result = self
        result.courses = orderedClasses.compactMap { course in
            guard !excluded.contains(course.id) else { return nil }
            var display = course
            if let name = classNames?[course.id] { display.info.name = name }
            return display
        }
        return result
    }
    var lowGrades: [CourseGrade] { grades.filter(\.needsReview) }
    var grades: [CourseGrade] { sortedGrades(ignored:false) }

    // Only history shows the original Canvas score of excluded rows.
    var ignoredGrades: [CourseGrade] { sortedGrades(ignored:true) }

    private func sortedGrades(ignored:Bool) -> [CourseGrade] {
        courses.flatMap { course in
            course.items.compactMap { item -> CourseGrade? in
                guard (item.adjustment == .ignored) == ignored else { return nil }
                if !ignored { return CourseGrade(course.info,item) }
                var original = item
                original.adjustment = nil
                return CourseGrade(course.info,original)
            }
        }.sorted { a,b in
            if a.graded != b.graded { return (a.graded ?? .distantPast) > (b.graded ?? .distantPast) }
            return (a.course.name,a.item.name,a.id) < (b.course.name,b.item.name,b.id)
        }
    }
    func reviewed(_ grade: CourseGrade) -> Bool { reviews?[grade.id]?.matches(grade) == true }
    struct TaskRow: Identifiable {
        let course: ClassInfo
        let item: WorkItem
        var id: String { "\(course.id)-\(item.id)" }
        let deadline: Date?
        init(course: ClassInfo,item: WorkItem) {
            self.course = course
            self.item = item
            deadline = item.due
        }
        var missing: Bool { item.submission?.missing == true }
    }
    var work: [TaskRow] {
        courses.flatMap { course in
            course.items.compactMap { item -> TaskRow? in
                guard item.adjustment != .ignored, item.submission?.excused != true,
                      item.pending || item.submission?.missing == true else { return nil }
                return TaskRow(course:course.info,item:item)
            }
        }.sorted { ($0.deadline ?? .distantFuture, $0.id) < ($1.deadline ?? .distantFuture, $1.id) }
    }
    func monthAgenda(containing date: Date, calendar: Calendar = .current,
                     outstandingOnly: Bool = false) -> [Date:[TaskRow]] {
        guard let span = calendar.dateInterval(of:.month,for:date) else { return [:] }
        var result = [Date:[TaskRow]]()
        for course in courses {
            for item in course.items {
                guard item.published != false, item.submission?.excused != true else { continue }
                let row = TaskRow(course:course.info,item:item)
                guard !outstandingOnly || row.missing || item.pending,
                      let due = row.deadline, due >= span.start, due < span.end else { continue }
                result[calendar.startOfDay(for:due),default:[]].append(row)
            }
        }
        return result.mapValues { rows in
            rows.sorted { ($0.deadline ?? .distantFuture,$0.id) < ($1.deadline ?? .distantFuture,$1.id) }
        }
    }
    enum DeadlineGroup: String, Hashable {
        case today = "Today", tomorrow = "Tomorrow", missing = "Missing"
        case later = "Later", overdue = "Past due", undated = "No due date"
    }
    func deadlines(at now: Date, calendar: Calendar = .current) -> [DeadlineGroup:[TaskRow]] {
        let start = calendar.startOfDay(for:now)
        let tomorrow = calendar.date(byAdding:.day,value:1,to:start) ?? .distantFuture
        let after = calendar.date(byAdding:.day,value:2,to:start) ?? .distantFuture
        return Dictionary(grouping:work) { row -> DeadlineGroup in
            if row.missing { return .missing }
            guard let date = row.deadline else { return .undated }
            if date < start { return .overdue }
            if date < tomorrow { return .today }
            if date < after { return .tomorrow }
            return .later
        }
    }
    var pending: [WorkItem] { work.map(\.item) }
    var sparkHistory:[SparkEntry]? = nil
    var savedAnswers:[SparkEntry] {
        let visible = Set(visibleSnapshot.courses.map(\.id))
        let hidden = Set(hiddenIDs ?? [])
        return (sparkHistory ?? []).filter { entry in
            entry.courses.allSatisfy { visible.contains($0) || ($0 < 0 && !hidden.contains($0)) }
        }
    }
    var sparkRows:[TaskRow] {
        let rows = work
        return Array((rows.filter { $0.missing } + rows.filter { !$0.missing }).prefix(5))
    }
    var overview: String {
        let first = sparkRows
        if first.isEmpty { return "No outstanding assignments found in this snapshot." }
        return first.map { row in
            let date = row.item.due?.formatted(date:.abbreviated,time:.shortened) ?? "No due date"
            let status = row.missing ? "Missing" : "Outstanding"
            return "• \(status) · \(row.course.name) · \(row.item.name) — \(date)"
        }.joined(separator:"\n")
    }
}

protocol CanvasTransport {
    func send(_ request: URLRequest) async throws -> (Data, HTTPURLResponse)
}
final class DirectTransport: NSObject, CanvasTransport, URLSessionTaskDelegate {
    func urlSession(_ session: URLSession, task: URLSessionTask, willPerformHTTPRedirection response: HTTPURLResponse,
                    newRequest request: URLRequest, completionHandler: @escaping (URLRequest?) -> Void) {
        completionHandler(nil)
    }
    func send(_ request: URLRequest) async throws -> (Data, HTTPURLResponse) {
        let config = URLSessionConfiguration.ephemeral
        config.urlCache = nil
        config.httpCookieStorage = nil
        config.urlCredentialStorage = nil
        config.timeoutIntervalForRequest = 25
        let session = URLSession(configuration: config, delegate:self, delegateQueue:nil)
        defer { session.invalidateAndCancel() }
        let (bytes,response) = try await session.bytes(for:request)
        let limit = request.value(forHTTPHeaderField:"Accept") == "text/calendar" ? 1048576 : 16 * 1024 * 1024
        guard response.expectedContentLength <= limit else { throw SyncIssue.malformed }
        var data = Data()
        for try await byte in bytes {
            guard data.count < limit else { throw SyncIssue.malformed }
            data.append(byte)
        }
        guard let http = response as? HTTPURLResponse else { throw SyncIssue.malformed }
        return (data,http)
    }
}

struct CanvasAPI {
    let login: Login
    let transport: CanvasTransport
    static func assignmentURL(origin:String, course:Int, item:Int) -> URL? {
        guard course > 0, item > 0, let school = try? school(origin) else { return nil }
        return URL(string:"\(school)/courses/\(course)/assignments/\(item)")
    }

    static func school(_ input: String) throws -> String {
        guard let c = URLComponents(string:input.trimmingCharacters(in:.whitespacesAndNewlines)),
              c.scheme?.lowercased() == "https", let host = c.host?.lowercased(), host.count <= 253, host.contains("."),
              host.split(separator:".",omittingEmptySubsequences:false).allSatisfy({
                  (1...63).contains($0.count) && $0.first != "-" && $0.last != "-"
              }),
              host.utf8.allSatisfy({ (97...122).contains($0) || (48...57).contains($0) || $0 == 45 || $0 == 46 }),
              c.user == nil, c.password == nil, c.query == nil, c.fragment == nil,
              ["","/"].contains(c.percentEncodedPath), (1...65535).contains(c.port ?? 443) else { throw SyncIssue.school }
        return "https://" + host + ((c.port ?? 443) == 443 ? "" : ":\(c.port!)")
    }
    private func get<T: Decodable>(_ url: URL, path: String) async throws -> (T,String?) {
        try Task.checkCancellation()
        try login.check()
        guard try Self.school(login.origin) == login.origin,
              let c = URLComponents(url:url,resolvingAgainstBaseURL:true),
              c.scheme == "https", c.host?.lowercased() == URL(string:login.origin)?.host,
              (c.port ?? 443) == (URL(string:login.origin)?.port ?? 443),
              c.user == nil, c.password == nil, c.fragment == nil, c.percentEncodedPath == path,
              !(c.queryItems ?? []).contains(where: { $0.name.lowercased() == "access_token" }),
              !(c.queryItems ?? []).contains(where: { $0.value?.contains(login.token) == true }),
              !url.absoluteString.contains(login.token) else { throw SyncIssue.unsafe }
        var request = URLRequest(url:url)
        request.setValue("Bearer " + login.token,forHTTPHeaderField:"Authorization")
        request.setValue("application/json",forHTTPHeaderField:"Accept")
        let (data,response) = try await transport.send(request)
        try Task.checkCancellation()
        guard response.url == url else { throw SyncIssue.unsafe }
        switch response.statusCode {
        case 200: break
        case 401: throw SyncIssue.denied
        case 403: throw SyncIssue.forbidden
        case 429: throw SyncIssue.busy
        case 300..<400: throw SyncIssue.unsafe
        default: throw SyncIssue.offline
        }
        guard let value = try? JSONDecoder().decode(T.self,from:data) else { throw SyncIssue.malformed }
        return (value,response.value(forHTTPHeaderField:"Link"))
    }
    func profile() async throws -> Student {
        let path = "/api/v1/users/self/profile"
        guard let url = URL(string:login.origin + path) else { throw SyncIssue.school }
        let (user,_): (Student,String?) = try await get(url,path:path)
        guard user.id > 0, login.account == 0 || login.account == user.id else { throw SyncIssue.changed }
        return user
    }
    func pages<T: Decodable>(_ path:String, query:String) async throws -> [T] {
        guard var url = URL(string:login.origin + path + "?" + query) else { throw SyncIssue.school }
        var seen = Set<URL>(), output = [T]()
        for _ in 0..<50 {
            guard seen.insert(url).inserted else { throw SyncIssue.unsafe }
            let (rows,link): ([T],String?) = try await get(url,path:path)
            output += rows
            guard output.count <= 10000 else { throw SyncIssue.malformed }
            guard let link else { return output }
            let parts = link.components(separatedBy:">")
            var next: URL?
            for i in parts.indices.dropFirst() {
                let attrs = parts[i].prefix { $0 != "<" }.lowercased().filter { !$0.isWhitespace && $0 != "\"" }
                if attrs.split(whereSeparator: { $0 == ";" || $0 == "," }).contains("rel=next") {
                    guard let bracket = parts[i-1].lastIndex(of:"<"),
                          let target = URL(string:String(parts[i-1][parts[i-1].index(after:bracket)...]),relativeTo:url)?.absoluteURL,
                          next == nil else { throw SyncIssue.unsafe }
                    next = target
                }
            }
            guard let next else {
                if link.lowercased().contains("next") && !link.contains(">") { throw SyncIssue.malformed }
                return output
            }
            url = next
        }
        throw SyncIssue.unsafe
    }
    func comments(for snapshot:SchoolSnapshot) async throws -> [Int:[FeedbackMessage]] {
        var result = [Int:[FeedbackMessage]]()
        for course in snapshot.courses where course.id > 0 {
            try Task.checkCancellation()
            do {
                let rows:[SubmissionFeedback] = try await pages("/api/v1/courses/\(course.id)/students/submissions",
                    query:"include%5B%5D=submission_comments&per_page=100")
                let assignments = Set(course.items.filter { $0.locked_for_user != true && $0.published != false }.map(\.id))
                let own = rows.filter { $0.user_id == login.account && assignments.contains($0.assignment_id) }
                guard rows.isEmpty || rows.contains(where:{ $0.user_id == login.account }) else { continue }
                guard own.allSatisfy({ $0.submission_comments != nil }) else { continue }
                var seen = Set<Int>()
                result[course.id] = own.flatMap { row in
                    (row.submission_comments ?? []).compactMap { comment -> FeedbackMessage? in
                        guard let author = comment.author_id, author != login.account,
                              seen.insert(comment.id).inserted else { return nil }
                        return FeedbackMessage(commentID:comment.id, courseID:course.id,
                            assignmentID:row.assignment_id, body:comment.comment ?? "",
                            date:comment.created_at ?? "")
                    }
                }
            } catch SyncIssue.forbidden { continue }
              catch SyncIssue.malformed { continue }
              catch SyncIssue.offline { break }
        }
        return result
    }
    func snapshot() async throws -> SchoolSnapshot {
        let user = try await profile()
        let courses: [ClassInfo] = try await pages("/api/v1/courses",query:"enrollment_state=active&include%5B%5D=total_scores&include%5B%5D=current_grading_period_scores&per_page=100")
        var result = [CanvasCourse]()
        for course in courses {
            guard course.id > 0, !result.contains(where: { $0.id == course.id }) else { throw SyncIssue.malformed }
            let rows: [WorkItem] = try await pages("/api/v1/courses/\(course.id)/assignments",
                query:"include%5B%5D=submission&order_by=due_at&per_page=100")
            guard Set(rows.map(\.id)).count == rows.count,
                  rows.allSatisfy({ $0.id > 0 && ($0.due_at == nil || $0.due != nil) }) else { throw SyncIssue.malformed }
            result.append(CanvasCourse(info:course,items:rows.filter { $0.published != false }.map { $0.preparedForDashboard() }))
        }
        let unresolved = result.indices.filter {
            result[$0].info.hide_final_grades != true && result[$0].info.publishedGrade(for:user.id) == nil
        }
        if !unresolved.isEmpty {
            do {
                let records: [ClassInfo.Enrollment] = try await pages("/api/v1/users/self/enrollments",
                    query:"type%5B%5D=StudentEnrollment&state%5B%5D=active&per_page=100")
                for index in unresolved {
                    var info = result[index].info
                    let matching = records.filter {
                        $0.user_id == user.id && $0.course_id == info.id && $0.matches(user.id,course:info.id)
                    }
                    guard !matching.isEmpty else { continue }
                    info.enrollments = (info.enrollments ?? []) + matching
                    result[index] = CanvasCourse(info:info,items:result[index].items)
                }
            } catch SyncIssue.forbidden { /* Optional endpoint restricted by the school. */ }
              catch SyncIssue.offline { /* Assignment sync already completed. */ }
              catch SyncIssue.malformed { /* Keep the valid course data. */ }
        }
        try Task.checkCancellation()
        return SchoolSnapshot(origin:login.origin,student:user,courses:result,updated:Date())
    }
}
#endif

#if DEBUG || PERSONAL_BETA
struct PortableBackup {
    static let limit = 4_000_000
    private static let header = Data("EmberGuide/1\n".utf8)
    let bytes:Data
    let code:String

    init(_ snapshot:SchoolSnapshot) throws {
        let key = SymmetricKey(size:.bits256)
        let payload = try JSONEncoder().encode(RestorePoint(snapshot))
        guard let sealed = try AES.GCM.seal(payload,using:key,authenticating:Self.header).combined,
              sealed.count + Self.header.count <= Self.limit else { throw SyncIssue.storage }
        bytes = Self.header + sealed
        code = key.withUnsafeBytes { Data($0).base64EncodedString() }
    }
    static func preview(_ bytes:Data,code:String,in snapshot:SchoolSnapshot) throws -> RestorePoint {
        guard bytes.count <= limit,bytes.starts(with:header),
              let raw = Data(base64Encoded:code.trimmingCharacters(in:.whitespacesAndNewlines)),
              raw.count == 32 else { throw SyncIssue.storage }
        let box = try AES.GCM.SealedBox(combined:bytes.dropFirst(header.count))
        let payload = try AES.GCM.open(box,using:SymmetricKey(data:raw),authenticating:header)
        let point = try JSONDecoder().decode(RestorePoint.self,from:payload)
        guard point.names.values.allSatisfy({ !$0.isEmpty && $0.count <= 140 }),
              point.weights.values.allSatisfy({ Set($0.categories.map(\.id)).count == $0.categories.count }),
              Set(point.order ?? []).count == (point.order ?? []).count else { throw SyncIssue.changed }
        _ = try point.applying(to:snapshot)
        return point
    }
}

struct RestorePoint:Codable,Identifiable {
    // nil denotes a manual point, false retains a paused automatic point.
    var automatic:Bool? = nil
    var id = UUID()
    var created = Date()
    let origin:String
    let account:Int
    let names:[Int:String]
    let work:[Int:LocalAssignment]
    let weights:[Int:CourseWeights]
    let edits:[String:LocalGrade]?
    let reviews:[String:CanvasReviewStamp]?
    let aliases:[Int:String]?
    let order:[Int]?
    let hidden:[Int]?
    let dates:[String:String]?
    let imported:[String:[String]]?
    let term:SchoolTerm?
    let counts:[String:Int]?
    let badges:[String:String]?
    let target:Int?
    let autoCategorize:Bool?
    var classes:Int { names.count }
    var assignments:Int { work.count }
    init(_ data:SchoolSnapshot) {
        origin = data.origin
        account = data.student.id
        names = Dictionary(uniqueKeysWithValues:data.courses.filter { $0.id < 0 }.map { ($0.id,$0.info.name) })
        work = data.localWork ?? [:]
        weights = Dictionary(uniqueKeysWithValues:data.courses.compactMap { c in c.weights.map { (c.id,$0) } })
        edits = data.localGrades
        reviews = data.reviews
        aliases = data.classNames
        order = data.classOrder
        hidden = data.hiddenIDs
        dates = data.schoolDates
        imported = data.importedDays
        term = data.term
        counts = data.missingDays
        badges = data.earnedBadges
        target = data.scoreTarget
        autoCategorize = data.automaticCategories == nil ? nil : true
    }
    func applying(to current:SchoolSnapshot) throws -> SchoolSnapshot {
        guard current.origin == origin, current.student.id == account, names.keys.allSatisfy({$0 < 0}),
              work.allSatisfy({ $0.key == $0.value.id && $0.value.valid && ($0.value.course > 0 || names[$0.value.course] != nil) })
        else { throw SyncIssue.changed }
        var data = current
        data.courses.removeAll { $0.id < 0 }
        for id in names.keys.sorted() {
            guard let name = names[id] else { continue }
            data.courses.append(CanvasCourse(info:ClassInfo(id:id,name:name,hide_final_grades:nil,enrollments:nil),items:[]))
        }
        let grouped = Dictionary(grouping:work.values,by:{$0.course})
        for i in data.courses.indices {
            let id = data.courses[i].id
            data.courses[i].weights = weights[id]
            data.courses[i].items.removeAll { $0.id < 0 }
            for j in data.courses[i].items.indices { data.courses[i].items[j].adjustment = nil }
            data.courses[i].items += (grouped[id] ?? []).sorted { $0.due < $1.due }.map(WorkItem.init(local:))
        }
        data.localWork = work
        data.localGrades = edits
        data.reconcileGrades()
        data.reviews = reviews
        data.classNames = aliases
        data.classOrder = order
        data.hiddenIDs = hidden
        let excluded = Set(hidden ?? [])
        data.messages?.removeAll { excluded.contains($0.courseID) }
        data.gradeUpdates?.removeAll { excluded.contains($0.course) }
        for id in excluded { data.feedback?[id] = nil }
        data.schoolDates = dates
        // Keep a live subscription on the destination device independent of saved files.
        if current.feedUpdated == nil { data.importedDays = imported }
        data.term = term
        data.missingDays = counts
        data.earnedBadges = badges
        data.scoreTarget = target
        if autoCategorize == true {
            var settings = data.automaticCategories ?? GradeCategorization()
            for course in data.courses {
                if let weights = course.weights {
                    settings.pending[course.id]?.subtract(weights.assignments.keys.compactMap(Int.init))
                } else { settings.pending[course.id] = nil }
            }
            settings.generated = [:]
            data.automaticCategories = settings
        } else { data.automaticCategories = nil }
        return data
    }
}

extension PersonalStore {
    func pointFile(_ login:Login) -> URL { file(login).appendingPathExtension("points") }
    @MainActor func points(for login:Login) throws -> [RestorePoint] {
        guard try vault.load()?.slot == login.slot else { throw SyncIssue.changed }
        let url = pointFile(login)
        guard FileManager.default.fileExists(atPath:url.path) else { return [] }
        let list = try JSONDecoder().decode([RestorePoint].self,from:Data(contentsOf:url))
        guard list.allSatisfy({$0.origin == login.origin && $0.account == login.account}) else { throw SyncIssue.changed }
        return list
    }
    @MainActor func refreshAutomatic(_ login:Login,now:Date = Date(),calendar:Calendar = .current) throws {
        var list = try points(for:login)
        guard let index = list.firstIndex(where:{ $0.automatic == true }),
              !calendar.isDate(list[index].created,inSameDayAs:now) else { return }
        var point = RestorePoint(try restore(login))
        point.created = now
        point.automatic = true
        list[index] = point
        try JSONEncoder().encode(list).write(to:pointFile(login),options:[.atomic,.completeFileProtection])
    }
    enum Recovery { case automatic(Bool), create, restore(UUID), remove(UUID), portable(RestorePoint) }
    @MainActor func recover(_ action:Recovery,in snapshot:SchoolSnapshot) throws -> (SchoolSnapshot,[RestorePoint]) {
        guard let login = try vault.load(),login.account == snapshot.student.id,login.origin == snapshot.origin else { throw SyncIssue.changed }
        var list = try points(for:login)
        var data = try restore(login)
        let manualCount = list.filter { $0.automatic == nil }.count
        switch action {
        case let .automatic(enabled):
            if let index = list.firstIndex(where:{ $0.automatic != nil }) {
                list[index].automatic = enabled
            } else if enabled {
                var point = RestorePoint(data)
                point.automatic = true
                list.insert(point,at:0)
            }
        case .create:
            guard manualCount < 5 else { throw SyncIssue.storage }
            list.insert(RestorePoint(data),at:0)
        case let .remove(id):
            guard let index = list.firstIndex(where:{$0.id == id}) else { throw SyncIssue.changed }
            list.remove(at:index)
        case let .portable(point):
            // Save a rollback point before replacing any local work.
            guard manualCount < 5 else { throw SyncIssue.storage }
            var applied = try point.applying(to:data)
            applied.recordActivity(from:data,login:login,source:.recovery)
            list.insert(RestorePoint(data),at:0)
            try JSONEncoder().encode(list).write(to:pointFile(login),options:[.atomic,.completeFileProtection])
            try JSONEncoder().encode(applied).write(to:file(login),options:protection(login))
            return (applied,list)
        case let .restore(id):
            guard let point = list.first(where:{$0.id == id}) else { throw SyncIssue.changed }
            let previous = data
            data = try point.applying(to:data)
            data.recordActivity(from:previous,login:login,source:.recovery)
            try JSONEncoder().encode(data).write(to:file(login),options:protection(login))
            return (data,list)
        }
        try JSONEncoder().encode(list).write(to:pointFile(login),options:[.atomic,.completeFileProtection])
        return (data,list)
    }
}

struct PersonalStore {
    let vault: Vault
    let folder: URL
    let transport: CanvasTransport
    func file(_ login: Login) -> URL { folder.appendingPathComponent(login.slot.uuidString) }
    func restore(_ login: Login) throws -> SchoolSnapshot {
        var snapshot = try JSONDecoder().decode(SchoolSnapshot.self,from:Data(contentsOf:file(login)))
        guard snapshot.origin == login.origin, snapshot.student.id == login.account else { throw SyncIssue.changed }
        snapshot.reconcileGrades()
        return snapshot
    }
    func validate(_ school:String, token:String, expiry:Date?) async throws -> (Login,Student) {
        let origin = try CanvasAPI.school(school)
        let temp = Login(origin:origin,token:token,expiry:expiry,account:0,slot:UUID())
        let account = try await CanvasAPI(login:temp,transport:transport).profile()
        return (Login(origin:origin,token:token,expiry:expiry,account:account.id,slot:temp.slot),account)
    }
    @MainActor func saveClasses(names:[Int:String], order:[Int]?, in snapshot:SchoolSnapshot) throws -> SchoolSnapshot {
        guard let login = try vault.load(), login.account == snapshot.student.id,
              login.origin == snapshot.origin else { throw SyncIssue.changed }
        var latest = try restore(login)
        let ids = Set(latest.courses.map(\.id))
        guard latest.updated == snapshot.updated, Set(names.keys).isSubset(of:ids) else { throw SyncIssue.changed }
        if let order {
            guard order.count == ids.count, Set(order) == ids else { throw SyncIssue.changed }
        }
        var aliases = (latest.classNames ?? [:]).filter { !ids.contains($0.key) }
        for course in latest.courses {
            let text = (names[course.id] ?? "").trimmingCharacters(in:.whitespacesAndNewlines)
            guard text.count <= 80 else { throw SyncIssue.malformed }
            if !text.isEmpty && text != course.info.name { aliases[course.id] = text }
        }
        latest.classNames = aliases
        latest.classOrder = order
        try JSONEncoder().encode(latest).write(to:file(login),options:protection(login))
        return latest
    }
    @MainActor func setGrade(_ change:GradeAdjustment?, course:Int, item:WorkItem, in snapshot:SchoolSnapshot, reason:String? = nil, undoOf:UUID? = nil) throws -> SchoolSnapshot {
        guard let login = try vault.load(), login.account == snapshot.student.id,
              login.origin == snapshot.origin else { throw SyncIssue.changed }
        var latest = try restore(login)
        guard latest.updated == snapshot.updated,
              let c = latest.courses.firstIndex(where:{ $0.id == course }),
              let i = latest.courses[c].items.firstIndex(where:{ $0.id == item.id }) else { throw SyncIssue.changed }
        let previous = latest
        let current = latest.courses[c].items[i]
        guard LocalGrade(item,change:.ignored).matches(current),
              current.adjustment == item.adjustment else { throw SyncIssue.changed }
        var saved = latest.localGrades ?? [:]
        let key = "\(course):\(item.id)"
        var normalized = change
        if case .score(let value) = change {
            guard current.canAdjust, value.isFinite, (0...99999).contains(value) else { throw SyncIssue.malformed }
            let rounded = (value * 100).rounded() / 100
            normalized = current.submission?.score == rounded ? nil : .score(rounded)
        }
        saved[key] = normalized.map { LocalGrade(current,change:$0) }
        latest.localGrades = saved.isEmpty ? nil : saved
        latest.courses[c].items[i].adjustment = normalized
        latest.recordActivity(from:previous,login:login,courseID:course,source:undoOf == nil ? .manual : .undo,reason:reason,undoOf:undoOf)
        try JSONEncoder().encode(latest).write(to:file(login),options:protection(login))
        return latest
    }
    @MainActor func saveWeights(_ weights:CourseWeights?, course:Int, in snapshot:SchoolSnapshot) throws -> SchoolSnapshot {
        guard let login = try vault.load(), login.account == snapshot.student.id,
              login.origin == snapshot.origin else { throw SyncIssue.changed }
        var latest = try restore(login)
        guard latest.updated == snapshot.updated,
              let index = latest.courses.firstIndex(where:{ $0.id == course }) else { throw SyncIssue.changed }
        let previous = latest
        latest.courses[index].weights = weights
        latest.recordActivity(from:previous,login:login,courseID:course)
        latest.automaticCategories?.generated[course] = nil
        if let weights {
            latest.automaticCategories?.pending[course]?.subtract(weights.assignments.keys.compactMap(Int.init))
        } else { latest.automaticCategories?.pending[course] = nil }
        try JSONEncoder().encode(latest).write(to:file(login),options:protection(login))
        return latest
    }
    @MainActor func saveVisibility(_ ids:[Int], in snapshot:SchoolSnapshot) throws -> SchoolSnapshot {
        guard let login = try vault.load(), login.account == snapshot.student.id,
              login.origin == snapshot.origin else { throw SyncIssue.changed }
        var latest = try restore(login)
        guard latest.updated == snapshot.updated else { throw SyncIssue.changed }
        for id in Set(ids).symmetricDifference(Set(latest.hiddenIDs ?? [])) {
            latest.feedback?[id] = nil
        }
        latest.messages?.removeAll { ids.contains($0.courseID) }
        latest.gradeUpdates?.removeAll { ids.contains($0.course) }
        latest.hiddenIDs = ids
        latest.recordBadges(on:Date())
        try JSONEncoder().encode(latest).write(to:file(login),options:protection(login))
        return latest
    }
    @MainActor func editSpark(_ entry:SparkEntry?,remove:Set<UUID>,in snapshot:SchoolSnapshot) throws -> SchoolSnapshot {
        guard let login = try vault.load(),login.account == snapshot.student.id,login.origin == snapshot.origin else { throw SyncIssue.changed }
        var latest = try restore(login)
        var list = latest.sparkHistory ?? []
        guard remove.isSubset(of:Set(latest.savedAnswers.map(\.id))) else { throw SyncIssue.changed }
        list.removeAll { remove.contains($0.id) }
        if var entry {
            guard latest.updated == snapshot.updated, !entry.question.isEmpty,entry.question.count <= 600,!entry.answer.isEmpty,entry.answer.count <= 24000,
                  latest.visibleSnapshot.overview == snapshot.visibleSnapshot.overview,
                  latest.visibleSnapshot.sparkRows.map(\.id) == snapshot.visibleSnapshot.sparkRows.map(\.id) else { throw SyncIssue.changed }
            let visible = Set(latest.visibleSnapshot.courses.map(\.id))
            guard entry.courses.isSubset(of:visible) else { throw SyncIssue.changed }
            if entry.courses.isEmpty { entry.courses = Set(snapshot.visibleSnapshot.sparkRows.map { $0.course.id }) }
            list.removeAll { $0.id == entry.id }
            list.insert(entry,at:0)
        }
        latest.sparkHistory = list.isEmpty ? nil : list
        try JSONEncoder().encode(latest).write(to:file(login),options:protection(login))
        return latest
    }
    @MainActor func editLocalClass(_ id:Int?,name:String?,in snapshot:SchoolSnapshot) throws -> SchoolSnapshot {
        guard let login = try vault.load(),login.account == snapshot.student.id,login.origin == snapshot.origin else { throw SyncIssue.changed }
        var data = try restore(login)
        let title = name?.trimmingCharacters(in:.whitespacesAndNewlines)
        if let title, !(1...80).contains(title.count) { throw SyncIssue.malformed }
        if let id {
            guard id < 0, let index = data.courses.firstIndex(where:{$0.id == id}),
                  snapshot.courses.first(where:{$0.id == id})?.info.name == data.courses[index].info.name else { throw SyncIssue.changed }
            if let title {
                data.courses[index].info.name = title
            } else {
                guard data.courses[index].items.isEmpty,
                      data.localWork?.values.contains(where:{$0.course == id}) != true else { throw SyncIssue.changed }
                data.courses.remove(at:index)
                data.hiddenIDs?.removeAll { $0 == id }
                data.classOrder?.removeAll { $0 == id }
            }
            data.classNames?[id] = nil
        } else {
            guard let title else { throw SyncIssue.malformed }
            var key = Int.random(in:-2000000000 ... -1)
            while data.courses.contains(where:{$0.id == key}) { key = Int.random(in:-2000000000 ... -1) }
            let info = ClassInfo(id:key,name:title,hide_final_grades:nil,enrollments:nil)
            data.courses.append(CanvasCourse(info:info,items:[]))
            data.classOrder?.append(key)
        }
        try JSONEncoder().encode(data).write(to:file(login),options:protection(login))
        return data
    }
    @MainActor func saveLocal(_ draft:LocalAssignment, remove:Bool = false, in snapshot:SchoolSnapshot, undoOf:UUID? = nil) throws -> SchoolSnapshot {
        guard let login = try vault.load(), login.account == snapshot.student.id, login.origin == snapshot.origin else { throw SyncIssue.changed }
        var data = try restore(login)
        guard (remove || draft.valid), let index = data.courses.firstIndex(where:{ $0.id == draft.course }),
              !(data.hiddenIDs ?? []).contains(draft.course) else { throw SyncIssue.malformed }
        let previous = data
        let prior = data.localWork?[draft.id]
        guard prior == snapshot.localWork?[draft.id], prior == nil || prior?.course == draft.course,
              !remove || prior != nil else { throw SyncIssue.changed }
        var item = draft
        item.title = draft.title.trimmingCharacters(in:.whitespacesAndNewlines)
        item.graded = draft.score == nil ? nil : (prior?.score == draft.score ? prior?.graded : Date())
        var records = data.localWork ?? [:]
        records[item.id] = remove ? nil : item
        data.localWork = records
        data.courses[index].items.removeAll { $0.id == item.id }
        if remove {
            data.courses[index].weights?.assignments[String(item.id)] = nil
        } else {
            data.courses[index].items.append(WorkItem(local:item))
        }
        if remove || item.score != prior?.score || item.points != prior?.points {
            data.reviews?["\(item.course):\(item.id)"] = nil
        }
        data.recordActivity(from:previous,login:login,courseID:draft.course,source:undoOf == nil ? .manual : .undo,undoOf:undoOf)
        try JSONEncoder().encode(data).write(to:file(login),options:protection(login))
        return data
    }
    @MainActor func saveTerm(_ term:SchoolTerm, in snapshot:SchoolSnapshot) throws -> SchoolSnapshot {
        guard term.schoolDays?.isEmpty == false else { throw SyncIssue.malformed }
        guard let login = try vault.load(), login.account == snapshot.student.id,
              login.origin == snapshot.origin else { throw SyncIssue.changed }
        var data = try restore(login)
        guard data.term == snapshot.term else { throw SyncIssue.changed }
        data.term = term
        data.recordBadges(on:Date())
        try JSONEncoder().encode(data).write(to:file(login),options:protection(login))
        return data
    }
    @MainActor func setScoreTarget(_ target:Int, in snapshot:SchoolSnapshot) throws -> SchoolSnapshot {
        guard (60...100).contains(target) else { throw SyncIssue.malformed }
        guard let login = try vault.load(), login.account == snapshot.student.id,
              login.origin == snapshot.origin else { throw SyncIssue.changed }
        var data = try restore(login)
        data.scoreTarget = target
        data.recordBadges(on:Date())
        try JSONEncoder().encode(data).write(to:file(login),options:protection(login))
        return data
    }
    func calendarFeed(_ link:String) async throws -> SchoolDateImport {
        guard link.utf8.count <= 4096, let parts = URLComponents(string:link),
              parts.scheme?.lowercased() == "https", let host = parts.host,
              parts.user == nil, parts.password == nil, parts.fragment == nil,
              (parts.port ?? 443) == 443, let url = parts.url else { throw SyncIssue.school }
        _ = try CanvasAPI.school("https://" + host)
        var request = URLRequest(url:url,cachePolicy:.reloadIgnoringLocalCacheData,timeoutInterval:12)
        request.setValue("text/calendar",forHTTPHeaderField:"Accept")
        let (bytes,http) = try await transport.send(request)
        guard http.statusCode == 200, http.url == url, bytes.count <= 1048576,
              let text = String(data:bytes,encoding:.utf8),
              let parsed = SchoolDateImport(text:text) else { throw SyncIssue.malformed }
        return parsed
    }
    @MainActor func saveCalendar(_ days:[String:[String]]?, link:String? = nil, in snapshot:SchoolSnapshot) throws -> SchoolSnapshot {
        guard let login = try vault.load(), login.account == snapshot.student.id, login.origin == snapshot.origin else { throw SyncIssue.changed }
        var data = try restore(login)
        guard data.importedDays == snapshot.importedDays, data.feedUpdated == snapshot.feedUpdated else { throw SyncIssue.changed }
        let prior = data
        var next = login
        next.calendarURL = link
        data.importedDays = days
        data.feedUpdated = link == nil ? nil : Date()
        data.feedFailed = nil
        try JSONEncoder().encode(data).write(to:file(login),options:protection(login))
        do { try vault.save(next) }
        catch {
            try JSONEncoder().encode(prior).write(to:file(login),options:protection(login))
            throw error
        }
        return data
    }
    @MainActor func saveSchoolDate(_ date:Date, title:String?, in snapshot:SchoolSnapshot) throws -> SchoolSnapshot {
        guard let login = try vault.load(), login.account == snapshot.student.id, login.origin == snapshot.origin else { throw SyncIssue.changed }
        var data = try restore(login)
        let key = SchoolSnapshot.dayKey(date)
        guard data.schoolDates?[key] == snapshot.schoolDates?[key] else { throw SyncIssue.changed }
        var dates = data.schoolDates ?? [:]
        if let title {
            let text = title.trimmingCharacters(in:.whitespacesAndNewlines)
            guard !text.isEmpty, text.count <= 100 else { throw SyncIssue.malformed }
            dates[key] = text
        } else { dates[key] = nil }
        data.schoolDates = dates
        try JSONEncoder().encode(data).write(to:file(login),options:protection(login))
        return data
    }
    @MainActor func readFeedback(_ id:UUID) throws -> SchoolSnapshot {
        try markFeedback([id],unread:false)
    }
    @MainActor func markFeedback(_ ids:Set<UUID>, unread:Bool) throws -> SchoolSnapshot {
        guard let login = try vault.load() else { throw SyncIssue.changed }
        var data = try restore(login)
        guard var rows = data.messages, !ids.isEmpty,
              ids.isSubset(of:Set(rows.map(\.id))) else { throw SyncIssue.changed }
        for index in rows.indices where ids.contains(rows[index].id) {
            rows[index].unread = unread
            data.feedbackLedger?.set(rows[index],unread:unread)
        }
        data.messages = rows
        try JSONEncoder().encode(data).write(to:file(login),options:protection(login))
        return data
    }
    @MainActor func updateFeedbackLedger(slot:UUID, expected:FeedbackLedger?, next:FeedbackLedger?) throws -> SchoolSnapshot {
        guard let login = try vault.load(), login.slot == slot else { throw SyncIssue.changed }
        var data = try restore(login)
        guard data.feedbackLedger == expected, next == nil || data.alerts?.fetchComments == true else { throw SyncIssue.changed }
        data.feedbackLedger = next
        data.applyFeedbackMarks()
        try JSONEncoder().encode(data).write(to:file(login),options:protection(login))
        return data
    }
    @MainActor func setReviewed(_ value: Bool, grade: CourseGrade, in snapshot: SchoolSnapshot) throws -> SchoolSnapshot {
        guard let login = try vault.load(), login.account == snapshot.student.id,
              login.origin == snapshot.origin else { throw SyncIssue.changed }
        var latest = try restore(login)
        guard latest.updated == snapshot.updated,
              let current = latest.lowGrades.first(where:{ $0.id == grade.id }),
              current.score == grade.score, current.points == grade.points else { throw SyncIssue.changed }
        var stamps = latest.reviews ?? [:]
        if value {
            if !latest.reviewed(current) {
                stamps[grade.id] = CanvasReviewStamp(score:grade.score, points:grade.points, date:Date())
            }
        } else { stamps.removeValue(forKey:grade.id) }
        latest.reviews = stamps
        try JSONEncoder().encode(latest).write(to:file(login),options:protection(login))
        return latest
    }
    func protection(_ login:Login) -> Data.WritingOptions {
        login.background == true ? [.atomic,.completeFileProtectionUntilFirstUserAuthentication] : [.atomic,.completeFileProtection]
    }
    @MainActor func configure(_ options:AlertOptions, background:Bool, in snapshot:SchoolSnapshot) throws -> SchoolSnapshot {
        guard let login = try vault.load(), login.account == snapshot.student.id, login.origin == snapshot.origin else { throw SyncIssue.changed }
        let prior = try restore(login)
        var latest = prior
        latest.alerts = options
        if !options.fetchComments { latest.messages = nil; latest.feedbackLedger = nil; latest.feedback = nil; latest.unavailableFeedback = nil }
        if !options.grades { latest.gradeUpdates = nil; latest.lastGrades = nil; latest.seenGrades = nil }
        else if latest.seenGrades == nil { latest.lastGrades = latest.gradeValues; latest.seenGrades = latest.gradeIDs }
        var next = login
        next.background = background
        try JSONEncoder().encode(latest).write(to:file(next),options:protection(next))
        // Alert preferences live in the snapshot. Only rewrite Keychain for a protection change.
        guard (login.background == true) != background else { return latest }
        do { try vault.save(next) }
        catch {
            try JSONEncoder().encode(prior).write(to:file(login),options:protection(login))
            throw error
        }
        return latest
    }
    @MainActor func sync(_ credentials: Login, replacing:Bool, renew:Bool = false, notify:(([CanvasAlert])->Void)? = nil) async throws -> SchoolSnapshot {
        let started = Date()
        var login = credentials
        var source = login
        if renew {
            guard replacing, let saved = try vault.load(), saved.origin == login.origin,
                  saved.account == login.account, saved.slot != login.slot else { throw SyncIssue.changed }
            source = saved
            login.background = saved.background
            login.calendarURL = saved.calendarURL
        }
        let preserving = !replacing || renew
        let api = CanvasAPI(login:login,transport:transport)
        var value = try await api.snapshot()
        var refreshed:SchoolDateImport?
        if preserving, let link = source.calendarURL {
            refreshed = try? await calendarFeed(link)
        }
        var changes = [CanvasAlert]()
        var comments = [Int:[FeedbackMessage]]()
        if preserving, let cached = try? restore(source), cached.alerts?.fetchComments == true {
            var visible = value
            visible.hiddenIDs = cached.hiddenIDs
            comments = try await api.comments(for:visible.visibleSnapshot)
        }
        try Task.checkCancellation()
        try login.check()
        let old = try vault.load()
        guard !preserving || (old?.slot == source.slot && old?.background == source.background && old?.calendarURL == source.calendarURL) else { throw SyncIssue.changed }
        if preserving && (renew || FileManager.default.fileExists(atPath:file(source).path)) {
            // Preserve user-authored data if protected storage is unavailable or decoding fails.
            guard let previous = try? restore(source) else { throw SyncIssue.storage }
            guard previous.updated <= started || previous.updated > Date() else { throw SyncIssue.changed }
            let hidden = Set(previous.hiddenIDs ?? [])
            comments = comments.filter { !hidden.contains($0.key) }
            if previous.alerts?.fetchComments == true {
                var old = [String:FeedbackMessage]()
                for m in previous.messages ?? [] { old["\(m.courseID):\(m.assignmentID):\(m.commentID)"] = m }
                // Resolve stable IDs before building the notification deep links.
                comments = comments.mapValues { rows in
                    rows.map { message in
                        var m = message
                        if let prior = old["\(m.courseID):\(m.assignmentID):\(m.commentID)"] {
                            m.id = prior.id
                            m.unread = prior.unread
                        } else {
                            m.unread = previous.feedback?[m.courseID]?.contains(m.commentID) == false
                        }
                        return m
                    }
                }
                value.messages = comments.values.flatMap { $0 }.sorted { $0.date > $1.date }
            }
            changes = value.detectChanges(from:previous,fetched:comments)
            value.feedbackLedger = previous.feedbackLedger
            value.applyFeedbackMarks()
            value.hiddenIDs = previous.hiddenIDs
            value.activity = previous.activity
            value.recordActivity(from:previous,login:login,source:.canvas)
            value.localGrades = previous.localGrades
            value.reconcileGrades()
            value.classNames = previous.classNames
            value.classOrder = previous.classOrder
            value.term = previous.term
            value.missingDays = previous.missingDays
            value.sparkHistory = previous.sparkHistory
            value.earnedBadges = previous.earnedBadges
            value.scoreTarget = previous.scoreTarget
            value.importedDays = refreshed?.days ?? previous.importedDays
            if source.calendarURL != nil {
                value.feedUpdated = refreshed == nil ? previous.feedUpdated : Date()
                value.feedFailed = refreshed == nil
            }
            value.schoolDates = previous.schoolDates
            value.localWork = previous.localWork
            for course in previous.courses where course.id < 0 {
                value.courses.append(CanvasCourse(info:course.info,items:[]))
            }
            for index in value.courses.indices {
                let id = value.courses[index].id
                let local = (value.localWork ?? [:]).values.filter { $0.course == id }.sorted { $0.due < $1.due }
                value.courses[index].items.append(contentsOf:local.map(WorkItem.init(local:)))
                value.courses[index].weights = previous.courses.first(where:{ $0.id == id })?.weights
            }
            if var automatic = previous.automaticCategories {
                automatic.collect(from:previous,into:value)
                value.automaticCategories = automatic
            }
            let stamps = previous.reviews ?? [:]
            var retained = [String:CanvasReviewStamp]()
            for grade in value.lowGrades where previous.reviewed(grade) {
                retained[grade.id] = stamps[grade.id]
            }
            value.reviews = retained
        }
        value.recordDay()
        value.recordBadges(on:value.updated)
        do {
            var directory = folder
            try FileManager.default.createDirectory(at:directory,withIntermediateDirectories:true)
            var flags = URLResourceValues()
            flags.isExcludedFromBackup = true
            try directory.setResourceValues(flags)
            try JSONEncoder().encode(value).write(to:file(login),options:protection(login))
            if replacing {
                do {
                    if renew, FileManager.default.fileExists(atPath:pointFile(source).path) {
                        try Data(contentsOf:pointFile(source)).write(to:pointFile(login),options:[.atomic,.completeFileProtection])
                    }
                    try vault.save(login)
                } catch {
                    try? FileManager.default.removeItem(at:pointFile(login))
                    try? FileManager.default.removeItem(at:file(login))
                    throw error
                }
                if let old, old.slot != login.slot {
                    try? FileManager.default.removeItem(at:file(old))
                    try? FileManager.default.removeItem(at:pointFile(old))
                }
            }
        } catch { throw SyncIssue.storage }
        // The protected points file can be unavailable during a locked background refresh.
        // Keep the prior point intact and retry at the next successful sync.
        try? refreshAutomatic(login)
        if !changes.isEmpty { notify?(changes) }
        return value
    }
    @MainActor func clear() throws {
        if FileManager.default.fileExists(atPath:folder.path) { try FileManager.default.removeItem(at:folder) }
        try vault.save(nil)
    }
}
struct DailyReport {
    let updated, today: Date
    let events: [String]
    let missing, overdue, due, tomorrow: [SchoolSnapshot.TaskRow]
    let grades: [CourseGrade]

    init(_ source: SchoolSnapshot, now: Date = Date(), calendar: Calendar = .current) {
        let data = source.visibleSnapshot
        updated = data.updated
        today = now
        let key = SchoolSnapshot.dayKey(now, zone:calendar.timeZone)
        let manual = data.schoolDates?[key].map { [$0] } ?? []
        var seen = Set<String>()
        events = (manual + (data.importedDays?[key] ?? [])).filter { seen.insert($0).inserted }
        let groups = data.deadlines(at:now, calendar:calendar).mapValues {
            $0.filter { $0.item.locked_for_user != true && $0.item.published != false }
        }
        missing = groups[.missing] ?? []
        overdue = groups[.overdue] ?? []
        due = groups[.today] ?? []
        tomorrow = groups[.tomorrow] ?? []
        grades = data.grades.history(at:now, days:7).filter {
            $0.item.locked_for_user != true && $0.item.published != false
        }
    }
}

#endif

// Retrieve from the full snapshot, but send only complete, bounded records to the local model.
struct SparkQuery {
    private static let filler: Set<String> = [
        "what","which","who","when","where","why","how","is","are","was","were",
        "the","a","an","of","for","in","on","at","to","by","with","about","or",
        "do","does","did","can","could","please","tell","me","find","show","my","i","and","s"
    ]
    static func words(_ text:String) -> Set<String> {
        let folded = text.folding(options:[.caseInsensitive,.diacriticInsensitive],locale:.current)
        return Set(folded.split { !$0.isLetter && !$0.isNumber }.map(String.init)).subtracting(filler)
    }
    let tokens:Set<String>
    init(_ text:String) { tokens = Self.words(text) }
    func matches(_ words:Set<String>) -> Bool { !tokens.isDisjoint(with:words) }
    func rank(course:String,title:String,body:String) -> Int {
        let name = Self.words(title)
        let subject = Self.words(course)
        var score = tokens.intersection(subject).count * 50 + tokens.intersection(name).count * 40
        if !name.isEmpty && name.isSubset(of:tokens) { score += 80 }
        if !subject.isEmpty && subject.isSubset(of:tokens) { score += 60 }
        if !body.isEmpty { score += min(24,tokens.intersection(Self.words(body)).count * 6) }
        return score
    }
}

struct SparkLibrary {
    struct Record {
        let courseID:Int
        let course:String
        let title:String
        var facts:String
        var detail = ""
        var priority = 0
        var date = Date.distantPast
        var summary = false
        var pending = false
        var missing = false
        var graded = false
        var feedback = false
        var attached = false
        var day:String?
        var material = false
        var impact:Double = 0
        var assignment:Int?
    }
    struct Selection {
        var json:String
        var courses:Set<Int>
        var evidence:[Record] = []
    }
    var records:[Record] = []
    let updated:Date
    #if DEBUG || PERSONAL_BETA
    init(_ snapshot:SchoolSnapshot, grade:(CanvasCourse)->String? = { _ in nil }) {
        updated = snapshot.updated
        let comments = Dictionary(grouping:snapshot.messages ?? []) { "\($0.courseID):\($0.assignmentID)" }
        for course in snapshot.visibleSnapshot.courses {
            let name = course.info.name
            var missing = 0, pending = 0, uncategorized = 0
            let categories = course.weights?.categories ?? []
            let math = SparkMath(course)
            for item in course.items where item.published != false && item.locked_for_user != true && item.submission?.excused != true {
                let mark = item.submission
                let score = CourseGrade(course.info,item)
                let absent = mark?.missing == true && item.adjustment != .ignored
                let open = (item.pending || absent) && item.adjustment != .ignored
                if absent { missing += 1 }
                if open { pending += 1 }
                let due = item.due
                var facts = [String]()
                if absent { facts.append("missing") }
                else if open { facts.append("outstanding") }
                if mark?.late == true { facts.append("late") }
                if let due { facts.append("due " + due.formatted(date:.abbreviated,time:.shortened)) }
                if let submitted = mark?.submitted_at { facts.append("submitted " + submitted) }
                if item.adjustment == .ignored { facts.append("ignored for grading") }
                else if item.adjustment != nil { facts.append("locally adjusted") }
                if item.id < 0 { facts.append("local assignment") }
                if item.omit_from_final_grade == true { facts.append("excluded from final grade") }
                if let value = item.effectiveScore { facts.append("score " + value.formatted()) }
                if let points = item.points_possible { facts.append("possible " + points.formatted()) }
                if let score {
                    facts.append(score.label)
                    if let date = score.graded { facts.append("graded " + date.formatted(date:.abbreviated,time:.omitted)) }
                }
                if GradeContribution(item) != nil, let weights = course.weights {
                    if let category = categories.first(where:{ $0.id == weights.assignments[String(item.id)] }) {
                        facts.append(category.name + " " + category.percent + "%")
                    } else { facts.append("uncategorized, excluded from weighted grade"); uncategorized += 1 }
                }
                let messages = comments["\(course.id):\(item.id)"] ?? []
                let feedback = messages.sorted { $0.date > $1.date }.map { "Feedback \($0.date): \($0.body)" }
                let text = (feedback + [item.instructions.map { "Instructions: " + $0 } ?? ""]).joined(separator:"\n")
                let effect = math.impact(item)
                if let effect, score != nil {
                    facts.append("Estimate change vs excluding this score: " + effect.formatted(.number.precision(.fractionLength(2))) + " percentage points")
                }
                let order = open ? (due ?? .distantFuture) : (score?.graded ?? due ?? .distantPast)
                records.append(Record(courseID:course.id,course:name,title:item.name,facts:facts.joined(separator:", "),
                    detail:text,priority:absent ? 30 : open ? 20 : 0,date:order,
                    pending:open,missing:absent,graded:score != nil,feedback:!feedback.isEmpty,day:due.map { SchoolSnapshot.dayKey($0) },impact:effect ?? 0,assignment:item.id))
            }
            var facts = ["\(pending) outstanding including \(missing) missing"]
            var safe = course
            safe.items.removeAll { $0.published == false || $0.locked_for_user == true }
            if let label = grade(safe) { facts.append("home grade " + label) }
            if let estimate = math.percent() {
                facts.append("Eligible work estimate " + estimate.formatted(.number.precision(.fractionLength(1))) + "%")
            }
            if !categories.isEmpty {
                facts.append(categories.map { "\($0.name) \($0.percent)%" }.joined(separator:", "))
                facts.append("\(uncategorized) uncategorized graded items")
            }
            records.append(Record(courseID:course.id,course:name,title:"Class summary",facts:facts.joined(separator:"; "),priority:10,summary:true))
        }
        var events = snapshot.importedDays ?? [:]
        for (day,event) in snapshot.schoolDates ?? [:] { events[day,default:[]].append(event) }
        for day in events.keys.sorted() {
            for event in Set(events[day] ?? []).sorted() {
                records.append(Record(courseID:0,course:"School calendar",title:event,facts:day,day:day))
            }
        }
    }

    #endif

    func retrieve(_ question:String, previous:String, lesson:Record?, budget:Int = 4800) async throws -> Selection {
        var library = self
        if var lesson, records.contains(where:{ $0.courseID == lesson.courseID && $0.summary }) {
            lesson.attached = true
            library.records.append(lesson)
        }
        return try library.selection(question,previous:previous,budget:budget)
    }

    func selection(_ question:String, previous:String = "", budget:Int = 4800, now:Date = Date()) throws -> Selection {
        let query = SparkQuery(question), prior = SparkQuery(previous)
        let grades = query.matches(["grade","grades","average","score","scores","weighted","weights","provisional"])
        let comments = query.matches(["comment","comments","feedback","teacher"])
        let summary = query.matches(["average","grade","grades","weights","weighted","provisional","classes"])
        let calendar = query.matches(["calendar","holiday","holidays","break","events"])
        #if DEBUG || PERSONAL_BETA
        let today = SchoolSnapshot.dayKey(now)
        let tomorrow = SchoolSnapshot.dayKey(Calendar.current.date(byAdding:.day,value:1,to:now) ?? now)
        let nextWeek = SchoolSnapshot.dayKey(Calendar.current.date(byAdding:.day,value:7,to:now) ?? now)
        let dueSoon = query.matches(["upcoming","soon","next","week","due","first","plan"])
        #endif
        let namedClasses = Set(records.compactMap { row -> Int? in
            guard row.summary else { return nil }
            let words = SparkQuery.words(row.course)
            return !words.isEmpty && words.isSubset(of:query.tokens) ? row.courseID : nil
        })
        let ranked = try records.enumerated().compactMap { index,row -> (Int,Int)? in
            try Task.checkCancellation()
            if !namedClasses.isEmpty && !namedClasses.contains(row.courseID) && !row.attached { return nil }
            var rank = query.rank(course:row.course,title:row.title,body:row.detail + " " + row.facts)
            rank += min(32,prior.rank(course:row.course,title:row.title,body:"") / 4)
            rank += row.priority
            if row.material && query.matches(["test","tests","quiz","exam","exams"]) &&
                SparkQuery(row.title + " " + row.detail).matches(["test","tests","quiz","exam","exams"]) { rank += 55 }
            if row.material && query.matches(["study","lesson","lessons","guide","notes","review","quiz","test","tests","announcements","exam"]) { rank += 40 }
            if query.matches(["drop","dropping","lower","why","hurting"]) && row.impact < 0 { rank += min(60,Int(min(10,-row.impact)*6)) }
            if comments && row.feedback { rank += 75 }
            if grades && row.graded { rank += 45 }
            if query.matches(["uncategorized","provisional","unassigned"]) && row.graded && row.facts.contains("uncategorized") { rank += 35 }
            if summary && row.summary { rank += 80 }
            if calendar && row.courseID == 0 { rank += 75 }
            #if DEBUG || PERSONAL_BETA
            if let day = row.day, row.pending || row.courseID == 0 {
                if day == tomorrow && query.matches(["tomorrow"]) { rank += 90 }
                if day == today && query.matches(["today","tonight"]) { rank += 90 }
                if day >= today && day < nextWeek && (dueSoon || calendar) { rank += 25 }
                if day < today && query.matches(["overdue"]) && row.pending { rank += 60 }
            }
            #endif
            if query.matches(["missing","overdue"]) && row.missing { rank += 45 }
            if row.summary && query.matches(["missing","outstanding"]) { rank += 70 }
            return (index,rank)
        }.sorted { a,b in
            let left = records[a.0], right = records[b.0]
            if left.attached != right.attached { return left.attached }
            if a.1 != b.1 { return a.1 > b.1 }
            if left.pending != right.pending { return left.pending }
            return left.pending ? left.date < right.date : left.date > right.date
        }
        var rows = [String](), used = 2, courses = Set<Int>(), evidence = [Record]()
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys,.withoutEscapingSlashes]
        for (index,_) in ranked {
            if budget - used < 80 { break }
            let row = records[index]
            var data = ["ref":"S"+String(rows.count+1),"class":String(row.course.prefix(90)), "title":String(row.title.prefix(120)), "facts":String(row.facts.prefix(450))]
            if !row.detail.isEmpty && rows.count < 8 {
                let parts = row.detail.split(whereSeparator:{ $0.isNewline })
                func relevance(_ part:Substring) -> Int {
                    let bonus = (comments && part.hasPrefix("Feedback ")) || (query.matches(["instructions","directions","requirements"]) && part.hasPrefix("Instructions:")) ? 50 : 0
                    return bonus + query.rank(course:"",title:"",body:String(part))
                }
                let best = parts.max { relevance($0) < relevance($1) }
                if let best {
                    let limit = rows.count < 2 ? 650 : 170
                    let match = best.split(whereSeparator:{ $0.isWhitespace }).first { query.matches(SparkQuery.words(String($0))) }
                    let start = match.flatMap { best.index($0.startIndex,offsetBy:-100,limitedBy:best.startIndex) } ?? best.startIndex
                    data["excerpt"] = String(best[start...].prefix(limit))
                }
            }
            var text = String(decoding:try encoder.encode(data),as:UTF8.self)
            let separator = rows.isEmpty ? 0 : 1
            if used + text.utf8.count + separator > budget, data.removeValue(forKey:"excerpt") != nil {
                text = String(decoding:try encoder.encode(data),as:UTF8.self)
            }
            let cost = text.utf8.count + separator
            guard used + cost <= budget else { continue }
            rows.append(text)
            evidence.append(row)
            used += cost
            if row.courseID != 0 { courses.insert(row.courseID) }
        }
        return Selection(json:"[" + rows.joined(separator:",") + "]",courses:courses,evidence:evidence)
    }
}

#if DEBUG || PERSONAL_BETA
extension PersonalStore {
    @MainActor func sparkLogin(for snapshot:SchoolSnapshot, course:Int) throws -> Login {
        guard let login = try vault.load(),login.account == snapshot.student.id,login.origin == snapshot.origin,
              snapshot.visibleSnapshot.courses.contains(where:{ $0.id == course && course > 0 }) else { throw SyncIssue.changed }
        let current = try restore(login)
        guard current.updated == snapshot.updated,
              current.visibleSnapshot.courses.contains(where:{ $0.id == course }) else { throw SyncIssue.changed }
        return login
    }

    @MainActor func sparkModules(_ snapshot:SchoolSnapshot, course:Int) async throws -> [CourseModule] {
        let login = try sparkLogin(for:snapshot,course:course)
        let modules = try await CanvasAPI(login:login,transport:transport).modules(course:course)
        try Task.checkCancellation()
        guard try sparkLogin(for:snapshot,course:course).slot == login.slot else { throw SyncIssue.changed }
        return modules.compactMap { module in
            guard !module.locked else { return nil }
            var copy = module
            copy.items = module.items?.filter { !$0.locked && ["Page","Discussion","Quiz"].contains($0.type) }
            return copy.items?.isEmpty == false ? copy : nil
        }
    }

    @MainActor func sparkLesson(_ snapshot:SchoolSnapshot, course:CanvasCourse, module:CourseModule,
                                item:CourseModule.Item) async throws -> SparkLibrary.Record {
        let login = try sparkLogin(for:snapshot,course:course.id)
        guard !module.locked,module.published != false,module.items?.contains(where:{ $0.id == item.id }) == true else { throw SyncIssue.forbidden }
        let lesson = try await CanvasAPI(login:login,transport:transport).lesson(item,course:course.id)
        try Task.checkCancellation()
        guard try sparkLogin(for:snapshot,course:course.id).slot == login.slot else { throw SyncIssue.changed }
        guard !lesson.text.isEmpty else { throw SyncIssue.malformed }
        if let id = lesson.assignmentID {
            guard course.items.contains(where:{ $0.id == id && $0.locked_for_user != true && $0.published != false }) else { throw SyncIssue.forbidden }
        }
        return SparkLibrary.Record(courseID:course.id,course:course.info.name,title:item.title,
            facts:"Selected \(item.type) from \(module.name)",detail:lesson.text)
    }
}
#endif

#if DEBUG || PERSONAL_BETA
struct WeeklyReport {
    let text:String
    init(_ snapshot:SchoolSnapshot, now:Date = Date(), calendar:Calendar = .current) {
        let data = snapshot.visibleSnapshot
        let today = calendar.startOfDay(for:now)
        let end = calendar.date(byAdding:.day,value:7,to:today) ?? today
        let start = calendar.date(byAdding:.day,value:-6,to:today) ?? today
        let date = DateFormatter()
        date.calendar = calendar
        date.timeZone = calendar.timeZone
        date.dateStyle = .medium
        let timestamp = DateFormatter()
        timestamp.timeZone = calendar.timeZone
        timestamp.dateStyle = .medium
        timestamp.timeStyle = .short
        var sections = ["Weekly report · " + date.string(from:now),"Canvas updated " + timestamp.string(from:data.updated)]
        func section(_ name:String,_ lines:[String]) {
            sections.append("\n\(name) (\(lines.count))")
            sections.append(contentsOf:lines.isEmpty ? ["None in saved data"] : lines)
        }
        var past = [String](), upcoming = [String]()
        for row in data.work where row.item.published != false && row.item.locked_for_user != true {
            let line = "\(row.course.name) · \(row.item.name)" + (row.deadline.map { " · " + timestamp.string(from:$0) } ?? "")
            if row.missing || (row.deadline ?? .distantFuture) < now {
                past.append((row.missing ? "Missing · " : "Overdue · ") + line)
            } else if let deadline = row.deadline, deadline < end { upcoming.append(line) }
        }
        section("Missing or overdue",past)
        section("Due today and the next six days",upcoming)
        var events = [String]()
        for offset in 0..<7 {
            guard let day = calendar.date(byAdding:.day,value:offset,to:today) else { continue }
            let key = SchoolSnapshot.dayKey(day,zone:calendar.timeZone)
            let names = (data.schoolDates?[key].map { [$0] } ?? []) + (data.importedDays?[key] ?? [])
            for title in Set(names).sorted() { events.append(date.string(from:day) + " · " + title) }
        }
        section("School events over seven days",events)
        section("Grades over the last seven days",data.grades.compactMap { grade in
            guard grade.item.locked_for_user != true,let day = grade.graded,day >= start,day <= now else { return nil }
            let note = grade.item.adjustment == nil ? "" : " · adjusted locally"
            return "\(date.string(from:day)) · \(grade.course.name) · \(grade.item.name) · \(grade.label)" + note
        })
        text = sections.joined(separator:"\n")
    }
}
#endif
