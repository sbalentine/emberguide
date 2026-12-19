#if DEBUG || PERSONAL_BETA
import Foundation
import CryptoKit

struct GradeAuthor: Codable, Equatable {
    let id: String
    let name: String

    // Keep the account identifier out of the shared event. Scope the alias to this workspace.
    static func current(_ login: Login, defaults: UserDefaults = .standard) -> GradeAuthor {
        let slot = login.slot.uuidString
        let user = defaults.stringArray(forKey: "family." + slot)?.first
        let key = "\(login.origin)|\(login.account)|\(user ?? slot)"
        let id = SHA256.hash(data: Data(key.utf8)).map { String(format:"%02x",$0) }.joined()
        let alias = defaults.string(forKey:"gradeName." + id) ?? ""
        let fallback = defaults.string(forKey:"gradeDefault." + id) ?? "Member " + id.prefix(4).uppercased()
        return GradeAuthor(id:id,name:alias.isEmpty ? fallback : alias)
    }

    static func clean(_ value: String) -> String {
        String(value.split(whereSeparator: \.isWhitespace).joined(separator:" ").prefix(40))
    }
}

struct GradeActivity: Codable, Identifiable, Equatable {
    enum Source: String, Codable, CaseIterable {
        case manual = "Manual"
        case canvas = "Canvas"
        case spark = "Spark"
        case recovery = "Recovery"
        case undo = "Undo"
    }
    struct Score: Codable, Equatable {
        let points: Double?
        let earned: Double?
        let graded: String?
        let adjustment: GradeAdjustment?
        let posted: String?
        init(_ item: WorkItem, original: Bool = false) {
            points = item.points_possible
            earned = item.submission?.score
            graded = item.submission?.graded_at
            adjustment = original ? nil : item.adjustment
            posted = item.submission?.excused == true ? "Excused" : item.postedGrade
        }
        var label: String {
            switch adjustment {
            case .ignored: return "Ignored"
            case .score(let n, let total): return (n?.formatted() ?? "Ungraded") + ((total ?? points).map { "/" + $0.formatted() } ?? "") + " (adjusted)"
            case nil: return posted ?? "Ungraded"
            }
        }
    }
    enum Change: Codable, Equatable {
        case grade(Score?, Score?)
        case category(String?, String?)
        case weights([CourseWeights.Category], [CourseWeights.Category])

        var summary: String {
            switch self {
            case .grade(let old,let new):
                return (old?.label ?? "Ungraded") + " → " + (new?.label ?? "Removed")
            case .category(let old,let new):
                return (old ?? "Unassigned") + " → " + (new ?? "Unassigned")
            case .weights(let old,let new):
                func describe(_ rows: [CourseWeights.Category]) -> String {
                    rows.isEmpty ? "Points" : rows.map { $0.name + " " + $0.percent + "%" }.joined(separator:", ")
                }
                return describe(old) + " → " + describe(new)
            }
        }
    }
    var id = UUID()
    var date = Date()
    let course: Int
    let courseName: String
    let assignment: Int?
    let title: String
    let author: GradeAuthor?
    let source: Source
    let change: Change
    var reason: String?
    var undoOf: UUID?
    var batchID: UUID?
    var batchCount: Int?

    func canUndo(in snapshot: SchoolSnapshot) -> Bool {
        guard source != .canvas, source != .undo, let assignment,
              case .grade(let before?,let after?) = change,
              !(snapshot.hiddenIDs ?? []).contains(course),
              let item = snapshot.courses.first(where: { $0.id == course })?.items.first(where: { $0.id == assignment }),
              Score(item) == after, before.points == after.points || assignment < 0,
              let events = snapshot.activity else { return false }
        // A delayed older family edit must never become undoable just because it arrived last.
        // When arrival and edit order disagree, fail closed even for identical scores.
        var latest: GradeActivity?
        for event in events where event.course == course && event.assignment == assignment {
            guard case .grade = event.change else { continue }
            if event.date > date { return false }
            latest = event
        }
        return latest == self
    }
}

extension SchoolSnapshot {
    mutating func appendActivity(_ event: GradeActivity) {
        if activity == nil { activity = [] }
        activity?.append(event)
    }

    // Compare the two committed states. This also covers restores and generated category choices.
    mutating func recordActivity(from previous: SchoolSnapshot, login: Login, courseID: Int? = nil,
                                 source: GradeActivity.Source = .manual, reason: String? = nil,
                                 undoOf: UUID? = nil) {
        let canvas = source == .canvas
        let author = canvas ? nil : GradeAuthor.current(login)
        let note = String((reason ?? "").trimmingCharacters(in:.whitespacesAndNewlines).prefix(240))
        let prior = previous.courses
        let current = courses
        let ids = courseID.map { [$0] } ?? Array(Set(prior.map(\.id) + current.map(\.id))).sorted()
        for id in ids {
            let old = prior.first { $0.id == id }
            let new = current.first { $0.id == id }
            if canvas && (id < 0 || old == nil || new == nil || (previous.hiddenIDs ?? []).contains(id)) { continue }
            guard let course = new ?? old else { continue }
            func event(_ item: WorkItem?, _ change: GradeActivity.Change) -> GradeActivity {
                GradeActivity(course:id,courseName:course.info.name,assignment:item?.id,
                              title:item?.name ?? "Category weights",author:author,source:source,
                              change:change,reason:note.isEmpty ? nil : note,undoOf:undoOf)
            }
            let a = old?.weights, b = new?.weights
            if !canvas && a?.categories != b?.categories {
                appendActivity(event(nil,.weights(a?.categories ?? [],b?.categories ?? [])))
            }
            let before = Dictionary((old?.items ?? []).map { ($0.id,$0) },uniquingKeysWith:{ first,_ in first })
            let after = Dictionary((new?.items ?? []).map { ($0.id,$0) },uniquingKeysWith:{ first,_ in first })
            for key in Set(before.keys).union(after.keys).sorted() {
                let left = before[key], right = after[key]
                guard let item = right ?? left else { continue }
                if canvas && (key < 0 || right == nil || item.published == false) { continue }
                if !canvas && a?.assignments[String(key)] != b?.assignments[String(key)] {
                    func category(_ plan: CourseWeights?) -> String? {
                        plan?.categories.first { $0.id == plan?.assignments[String(key)] }?.name
                    }
                    appendActivity(event(item,.category(category(a),category(b))))
                }
                let start = left.map { GradeActivity.Score($0,original:canvas) }
                let end = right.map { GradeActivity.Score($0,original:canvas) }
                if canvas {
                    let cleared = left.map { $0.adjustment != nil && !LocalGrade($0,change:.ignored).matches(item) } ?? false
                    guard cleared || start?.posted != end?.posted || start?.earned != end?.earned ||
                            (end?.earned != nil && start?.points != end?.points) else { continue }
                    if cleared {
                        var update = event(item,.grade(start,end))
                        update.reason = "Canvas updated this assignment and cleared the prior adjustment (" +
                            (left.map { GradeActivity.Score($0).label } ?? "local") + ")."
                        appendActivity(update)
                        continue
                    }
                } else if key > 0 {
                    guard start?.adjustment != end?.adjustment else { continue }
                } else {
                    guard start?.earned != end?.earned || (end?.earned != nil && start?.points != end?.points) else { continue }
                }
                appendActivity(event(item,.grade(start,end)))
            }
        }
    }
}

extension PersonalStore {
    @MainActor func undoGrade(_ event: GradeActivity, in snapshot: SchoolSnapshot) throws -> SchoolSnapshot {
        guard let login = try vault.load(), login.origin == snapshot.origin, login.account == snapshot.student.id,
              event.canUndo(in:snapshot), case .grade(let before?,_) = event.change,
              let id = event.assignment else { throw SyncIssue.changed }
        let latest = try restore(login)
        guard event.canUndo(in:latest),
              let item = latest.courses.first(where:{ $0.id == event.course })?.items.first(where:{ $0.id == id })
        else { throw SyncIssue.changed }
        if id < 0 {
            guard var draft = latest.localWork?[id], let points = before.points else { throw SyncIssue.changed }
            draft.score = before.earned
            draft.points = points
            return try saveLocal(draft,in:latest,undoOf:event.id)
        }
        return try setGrade(before.adjustment,course:event.course,item:item,in:latest,undoOf:event.id)
    }
}
#endif
