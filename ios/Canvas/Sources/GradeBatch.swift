#if DEBUG || PERSONAL_BETA
import Foundation

struct BatchGradeEdit {
    let course: Int
    let item: Int
    let adjustment: GradeAdjustment?
    var key: String { "\(course):\(item)" }

    static func parse(_ input: String, for item: WorkItem) throws -> GradeAdjustment? {
        let text = input.trimmingCharacters(in:.whitespacesAndNewlines).lowercased()
        switch text {
        case "ignore": return .ignored
        case "restore", "include": return nil
        default: break
        }
        var possible = item.effectivePossible
        func number(_ string: String) throws -> Double {
            let raw = string.trimmingCharacters(in:.whitespaces)
            guard raw.allSatisfy({ $0.isNumber || $0 == "." }),let value = Double(raw),
                  value.isFinite,value >= 0 else { throw SyncIssue.malformed }
            return value
        }
        let value: Double
        switch text {
        case "full", "full credit":
            guard let possible, possible > 0 else { throw SyncIssue.malformed }
            value = possible
        case let percent where percent.hasSuffix("%"):
            guard let possible, possible > 0 else { throw SyncIssue.malformed }
            value = try number(String(percent.dropLast())) / 100 * possible
        default:
            let parts = text.components(separatedBy:"/")
            if parts.count == 2 {
                possible = try number(parts[1])
            } else if parts.count != 1 { throw SyncIssue.malformed }
            value = try number(parts[0])
        }
        return try item.normalizedAdjustment(.score(value, possible: possible))
    }
}

extension WorkItem {
    var allowsBulkGrade: Bool {
        id > 0 && canAdjust
    }

    func normalizedAdjustment(_ change: GradeAdjustment?) throws -> GradeAdjustment? {
        guard case .score(let value, let total) = change else { return change }
        guard canAdjust, let possible = total ?? points_possible,
              possible.isFinite, (0...99999).contains(possible) else { throw SyncIssue.malformed }
        let override = possible == points_possible ? nil : possible
        guard let value else {
            guard submission?.score == nil else { throw SyncIssue.malformed }
            return override == nil ? nil : .score(nil, possible: override)
        }
        guard value.isFinite, (0...99999).contains(value) else { throw SyncIssue.malformed }
        let rounded = value == submission?.score ? value : (value * 100).rounded() / 100
        if submission?.score == rounded && override == nil { return nil }
        return .score(rounded, possible: override)
    }
}

extension SchoolSnapshot {
    mutating func applyAdjustment(_ change: GradeAdjustment?, courseIndex c: Int, itemIndex i: Int) throws {
        let current = courses[c].items[i]
        let key = "\(courses[c].id):\(current.id)"
        let normalized = try current.normalizedAdjustment(change)
        if let normalized {
            if localGrades == nil { localGrades = [:] }
            localGrades?[key] = LocalGrade(current,change:normalized)
        } else {
            localGrades?[key] = nil
            if localGrades?.isEmpty == true { localGrades = nil }
        }
        courses[c].items[i].adjustment = normalized
    }

    func projectedBatch(_ edits: [BatchGradeEdit]) throws -> SchoolSnapshot {
        guard !edits.isEmpty, Set(edits.map(\.key)).count == edits.count else { throw SyncIssue.malformed }
        var result = self
        for edit in edits {
            guard !(hiddenIDs ?? []).contains(edit.course),
                  let c = courses.firstIndex(where:{ $0.id == edit.course && $0.id > 0 }),
                  let i = courses[c].items.firstIndex(where:{ $0.id == edit.item && $0.allowsBulkGrade })
            else { throw SyncIssue.changed }
            try result.applyAdjustment(edit.adjustment,courseIndex:c,itemIndex:i)
            guard result.courses[c].items[i].adjustment != courses[c].items[i].adjustment else { throw SyncIssue.changed }
        }
        return result
    }

    func undoableBatch(_ batch: UUID) -> [GradeActivity]? {
        let events = (activity ?? []).filter { $0.batchID == batch }
        guard !events.isEmpty, events.allSatisfy({ $0.source == .spark && $0.batchCount == events.count && $0.canUndo(in:self) })
        else { return nil }
        return events
    }
}

extension PersonalStore {
    // Re-read the protected file once and commit all reviewed changes and their history together.
    @MainActor func saveGradeBatch(_ edits: [BatchGradeEdit], in original: SchoolSnapshot,
                                   reason: String? = nil, undo batch: UUID? = nil) throws -> SchoolSnapshot {
        guard let login = try vault.load(), login.origin == original.origin, login.account == original.student.id
        else { throw SyncIssue.changed }
        let latest = try restore(login)
        guard original.updated == latest.updated, original.classNames == latest.classNames else { throw SyncIssue.changed }
        var requested = edits
        var reversing = [String:UUID]()
        if let batch {
            guard let events = latest.undoableBatch(batch), let shown = original.undoableBatch(batch),
                  Set(events.map(\.id)) == Set(shown.map(\.id)) else { throw SyncIssue.changed }
            requested = try events.map { event in
                guard case .grade(let before?,_) = event.change, let id = event.assignment else { throw SyncIssue.changed }
                let edit = BatchGradeEdit(course:event.course,item:id,adjustment:before.adjustment)
                reversing[edit.key] = event.id
                return edit
            }
        }
        let classes = Set(requested.map(\.course))
        for id in classes {
            guard let old = original.courses.first(where:{ $0.id == id }),
                  let now = latest.courses.first(where:{ $0.id == id }),
                  old.weights == now.weights, old.items.map(\.id) == now.items.map(\.id),
                  zip(old.items,now.items).allSatisfy({ a,b in
                      a.name == b.name && a.due_at == b.due_at && a.submission?.missing == b.submission?.missing &&
                      a.allowsBulkGrade == b.allowsBulkGrade && GradeActivity.Score(a) == GradeActivity.Score(b)
                  }),
                  (original.activity ?? []).filter({ $0.course == id }).map(\.id) ==
                    (latest.activity ?? []).filter({ $0.course == id }).map(\.id)
            else { throw SyncIssue.changed }
        }
        var result = try latest.projectedBatch(requested)
        let start = latest.activity?.count ?? 0
        let group = UUID()
        for id in classes.sorted() {
            result.recordActivity(from:latest,login:login,courseID:id,source:batch == nil ? .spark : .undo,reason:reason)
        }
        guard var events = result.activity, events.count - start == requested.count else { throw SyncIssue.changed }
        for i in start..<events.count {
            events[i].batchID = group
            events[i].batchCount = requested.count
            if let assignment = events[i].assignment { events[i].undoOf = reversing["\(events[i].course):\(assignment)"] }
        }
        result.activity = events
        try JSONEncoder().encode(result).write(to:file(login),options:protection(login))
        return result
    }
}

struct GradeRequest {
    let course: String
    let assignment: String
    let value: String
    var inferred = false

    static func structured(_ line: String) -> GradeRequest? {
        let separator = line.contains("\t") ? "\t" : "|"
        let parts = line.components(separatedBy:separator).map { $0.trimmingCharacters(in:.whitespaces) }
        guard parts.count == 3, parts.allSatisfy({ !$0.isEmpty }) else { return nil }
        return GradeRequest(course:parts[0],assignment:parts[1],value:parts[2])
    }

    func resolve(in data: SchoolSnapshot, line: String) -> [GradeProposal] {
        func normalized(_ text: String) -> String {
            text.folding(options:[.caseInsensitive,.diacriticInsensitive],locale:Locale(identifier:"en_US_POSIX"))
                .split(whereSeparator:\.isWhitespace).joined(separator:" ")
        }
        func issue(_ message: String) -> [GradeProposal] { [GradeProposal(line:line,issue:message)] }
        let name = normalized(course), title = normalized(assignment)
        guard !name.isEmpty, !title.isEmpty else { return issue("Specify the class and assignment.") }
        if inferred {
            // Preserve units. A model that turns 90% into 90 points must not produce an actionable row.
            let action = normalized(value)
            if !["ignore","restore","include","full","full credit"].contains(action) {
                let raw = action.filter { !$0.isWhitespace }
                let pattern = #"(?<![0-9./-])"# + NSRegularExpression.escapedPattern(for:raw) + #"(?![0-9/%]|[.][0-9])"#
                guard !raw.isEmpty, line.filter({ !$0.isWhitespace }).range(of:pattern,options:.regularExpression) != nil
                else { return issue("The suggested score didn’t match the instructions. Use an explicit score and units.") }
            }
        }
        let visible = data.visibleSnapshot.courses.filter { $0.id > 0 }
        let classes = visible.filter { candidate in
            normalized(candidate.info.name) == name ||
            data.courses.contains { $0.id == candidate.id && normalized($0.info.name) == name }
        }
        let missing = title == "all missing" || title.hasPrefix("all missing before ")
        if missing {
            if inferred {
                let source = normalized(line)
                guard source.contains("missing"), source.split(whereSeparator:{ !$0.isLetter }).contains("all"),
                      !source.contains("before") || title.hasPrefix("all missing before ") else {
                    return issue("Confirm a missing-work rule using the three-column format.")
                }
            }
            guard classes.count == 1, let match = classes.first, normalized(value) == "ignore" else {
                return issue("Use one exact class name and ignore for a missing-work rule.")
            }
            var cutoff: Date?
            if title != "all missing" {
                let raw = String(title.dropFirst("all missing before ".count))
                let formatter = DateFormatter()
                formatter.locale = Locale(identifier:"en_US_POSIX")
                formatter.dateFormat = "yyyy-MM-dd"
                guard let date = formatter.date(from:raw), formatter.string(from:date) == raw,
                      line.contains(raw) else { return issue("Use a date like 2026-11-01.") }
                cutoff = date
            }
            let matches = match.items.filter { item in
                guard item.allowsBulkGrade, item.submission?.missing == true, item.adjustment != .ignored else { return false }
                if let cutoff { return item.due.map { $0 < cutoff } ?? false }
                return true
            }
            guard !matches.isEmpty else { return issue("No eligible missing assignments matched.") }
            return matches.map { item in
                GradeProposal(line:line,options:[.init(course:match,item:item)],choice:0,value:value,selected:!inferred)
            }
        }
        let candidates = classes.isEmpty ? visible.filter { normalized($0.info.name).contains(name) } : classes
        var options = [GradeTarget]()
        for candidate in candidates {
            for item in candidate.items where item.id > 0 && normalized(item.name).contains(title) {
                options.append(.init(course:candidate,item:item))
            }
        }
        let exact = options.filter { normalized($0.item.name) == title }
        if !exact.isEmpty { options = exact }
        guard !options.isEmpty else { return issue("No matching assignment. Check the class and title.") }
        let certain = classes.count == 1 && exact.count == 1
        var proposal = GradeProposal(line:line,options:options,choice:certain ? 0 : nil,value:value)
        proposal.selected = certain && !inferred && proposal.edit != nil
        return [proposal]
    }
}

struct GradeTarget {
    let courseID: Int
    let courseName: String
    let item: WorkItem
    init(course: CanvasCourse, item: WorkItem) {
        courseID = course.id
        courseName = course.info.name
        self.item = item
    }
    var label: String {
        let due = item.due?.formatted(date:.abbreviated,time:.omitted) ?? "No due date"
        return "\(courseName) · \(item.name) · \(due)"
    }
}

struct GradeProposal: Identifiable {
    let id = UUID()
    let line: String
    var issue: String? = nil
    var options: [GradeTarget] = []
    var choice: Int? = nil
    var value = ""
    var selected = false

    var target: GradeTarget? {
        guard let choice, options.indices.contains(choice) else { return nil }
        return options[choice]
    }
    var edit: BatchGradeEdit? {
        guard let target, target.item.allowsBulkGrade else { return nil }
        do {
            let next = try BatchGradeEdit.parse(value,for:target.item)
            guard next != target.item.adjustment else { return nil }
            return BatchGradeEdit(course:target.courseID,item:target.item.id,adjustment:next)
        } catch { return nil }
    }
    var summary: String {
        if let issue { return issue }
        guard let target else { return "Choose the assignment to include this change." }
        guard target.item.allowsBulkGrade else { return "Excused, unpublished or excluded from grading." }
        var item = target.item
        guard let edit else {
            do { _ = try BatchGradeEdit.parse(value,for:item); return "Already at this grade." }
            catch { return "Check the score and points possible." }
        }
        let before = GradeActivity.Score(item).label
        item.adjustment = edit.adjustment
        return before + " → " + GradeActivity.Score(item).label
    }
}
#endif
