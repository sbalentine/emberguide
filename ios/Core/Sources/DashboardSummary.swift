import Foundation

/// Offline dashboard data shared by native views.
public struct DashboardSummary: Encodable {
    public struct Row: Identifiable, Encodable {
        public let id: String
        public let reviewKey: String
        public let needsReview: Bool
        public let name: String
        public let score: Double
        public let possible: Double
        public let percentageLabel: String?
        public let date: String
        init(_ id: String, _ name: String, _ score: Double, _ possible: Double, _ date: String, excused: Bool = false) {
            self.id = id
            self.reviewKey = "\(id):\(score):\(possible)"
            needsReview = ReviewEligibility.needsReview(score: score, possible: possible, excused: excused, omitted: false)
            self.name = name
            self.score = score
            self.possible = possible
            self.date = date
            percentageLabel = GradeReview.label(score, possible)
        }
    }
    public struct Card: Identifiable, Encodable {
        public let id, name, icon, letter: String
        public let percent: Double
        public let rows: [Row]
        public var gradeBadge: String {
            GradeBadgeText.text(percent: GradeNumber.text(percent), letter: letter, label: nil) ?? letter
        }
    }
    public let cards: [Card]
    public let reviewIDs: [String]
    public var reviewKeys: [String] {
        cards.flatMap { $0.rows }.filter { $0.needsReview }.map { "\($0.id):\($0.score):\($0.possible)" }
    }
    public let greeting: String
    public let extraWork: [[String:String]]
    public let nextWork: [[String:String]]
    public static func demo(_ cache: DashboardCache) throws -> DashboardSummary {
        func load<T: Decodable>(_ name: String) throws -> T {
            guard let url = Bundle.emberGuideCore.url(forResource: name, withExtension: "json") else { throw CocoaError(.fileNoSuchFile) }
            return try JSONDecoder().decode(T.self, from: Data(contentsOf:url))
        }
        let manual: Manual = try load("manual_coursework")
        let edits: Overrides = try load("grade_overrides")
        let names: [String:String] = try load("course_name_mappings")
        let hidden: [String] = try load("hidden_courses")
        var courses = cache.courseNames
        for (key,c) in manual.courses { courses["manual-"+key] = c.name }
        var byCourse = [String:[String:Row]]()
        let formatter = ISO8601DateFormatter()
        for grade in cache.grades {
            guard let a = grade.assignment, a.omitFromFinalGrade != true,
                  let score = grade.score, let possible = a.pointsPossible else { continue }
            let edit = edits.canvas[String(grade.assignmentId)]
            guard edit?.hidden != true else { continue }
            let date = (grade.gradedAt ?? a.dueAt).map(formatter.string) ?? ""
            byCourse[String(a.courseId),default:[:]]["canvas-\(grade.assignmentId)"] =
                Row("canvas-\(grade.assignmentId)",a.name,edit?.score ?? score,edit?.points_possible ?? possible,date,excused:grade.excused == true)
        }
        for (id,grade) in edits.custom {
            byCourse[grade.course_id.value,default:[:]]["custom-"+id] =
                Row("custom-"+id,grade.name,grade.score,grade.points_possible,grade.graded_at)
        }
        var cards = [Card]()
        for (id,items) in byCourse {
            guard let original = courses[id], !hidden.contains(id) else { continue }
            let name = names[id] ?? original
            let rows = items.values.sorted { $0.date == $1.date ? $0.name < $1.name : $0.date > $1.date }
            let percent: Double?
            if let settings = edits.grading?[id], settings.mode == "weighted" {
                let totals = settings.categories.map { key,category in
                    let values = items.filter { settings.assignments[$0.key] == key }.values
                    return (values.reduce(0){$0+$1.score}, values.reduce(0){$0+$1.possible},category.weight)
                }
                percent = CategoryMath.percent(totals)
            } else {
                percent = PointsMath.percent(rows.reduce(0){$0+$1.score},rows.reduce(0){$0+$1.possible})
            }
            guard let percentage = percent, let letter = GradeScale.letter(percentage) else { continue }
            cards.append(Card(id:id,name:name,icon:CourseIcon.symbol(name),letter:letter,percent:percentage,rows:rows))
        }
        let extra = manual.assignments.values.compactMap { item -> [String:String]? in
            let course = "manual-"+item.course_id
            guard !item.completed, let name = courses[course], !hidden.contains(course) else {return nil}
            return ["name":item.name,"course":name,"due":item.due_at]
        }
        var calendar = Calendar(identifier:.gregorian)
        calendar.timeZone = TimeZone(identifier:"America/Los_Angeles")!
        let hour = calendar.component(.hour,from:cache.updatedAt ?? Date())
        var work = extra
        for event in cache.upcoming {
            guard let a = event.assignment, let due = a.dueAt ?? event.startAt,
                  let course = courses[String(a.courseId)], !hidden.contains(String(a.courseId)) else {continue}
            let sub = cache.submissions[String(a.courseId)]?[String(a.id)]
            let status = SubmissionLabel.status(sub?.missing == true, sub?.score, sub?.late == true, sub?.workflowState, sub?.submittedAt != nil)
            if status == "not-submitted" || status == "missing-status" {
                var item = ["name": a.name, "course":course, "due":formatter.string(from:due)]
                // Demo descriptions are plain text. Keep empty saved descriptions distinct from absent ones.
                item["instructions"] = a.description
                work.append(item)
            }
        }
        let now = cache.updatedAt ?? Date()
        let today = calendar.startOfDay(for:now)
        let ranked = work.compactMap { item -> (Int,Date,[String:String])? in
            guard let due = formatter.date(from:item["due"] ?? "") else {return nil}
            let offset = calendar.dateComponents([.day],from:today,to:calendar.startOfDay(for:due)).day ?? 0
            guard due >= now, due <= now.addingTimeInterval(7 * 86400) else {return nil}
            let rank = TaskPriority.rank(false,daysUntilDue:offset)
            var result = item
            result["priority"] = String(rank)
            return (rank,due,result)
        }.sorted { ($0.0,$0.1) < ($1.0,$1.1) }
        let eligible = cards.flatMap { card in card.rows.filter { $0.needsReview }.map { (card.name,$0) } }
        let indices = ReviewQueue.indices(eligible.map { course,row in
            let date = formatter.date(from:row.date.count == 10 ? row.date+"T12:00:00Z" : row.date)
            return (true,false,false,date.map { Int($0.timeIntervalSince1970) },course,row.name)
        })
        return DashboardSummary(cards:cards.sorted{$0.name < $1.name},reviewIDs:indices.map { eligible[$0].1.id },
            greeting:Welcome.greeting(hour,cache.profile?.shortName,cache.profile?.name),extraWork:extra,nextWork:ranked.map { $0.2 })
    }
}
private struct Manual: Decodable {
    struct ClassInfo: Decodable { let name:String }
    struct Task: Decodable { let course_id,name,due_at:String; let completed:Bool }
    let courses:[String:ClassInfo]
    let assignments:[String:Task]
}
private struct Overrides: Decodable {
    struct Identifier: Decodable {
        let value:String
        init(from decoder:Decoder) throws {
            let c = try decoder.singleValueContainer()
            if let text = try? c.decode(String.self) {value=text}
            else {value=String(try c.decode(Int.self))}
        }
    }
    struct Edit: Decodable { let score,points_possible:Double?; let hidden:Bool? }
    struct Custom: Decodable { let course_id:Identifier; let name,graded_at:String; let score,points_possible:Double }
    struct Settings: Decodable {
        struct Category: Decodable {let weight:Double}
        let mode:String
        let categories:[String:Category]
        let assignments:[String:String]
    }
    let canvas:[String:Edit]
    let custom:[String:Custom]
    let grading:[String:Settings]?
}
