import SwiftUI
import EmberGuideCore

@main
struct EmberGuideApp: App {
    var body: some Scene {
        WindowGroup {
            Dashboard()
                .preferredColorScheme(.dark)
                .tint(.lavender)
        }
    }
}

private extension Color {
    static let ink = Color(red: 0.044, green: 0.04, blue: 0.089)
    static let panel = Color(red: 0.078, green: 0.068, blue: 0.14)
    static let lavender = Color(red: 0.72, green: 0.70, blue: 1)
    static let muted = Color(red: 0.71, green: 0.69, blue: 0.81)
    static let edge = Color.lavender.opacity(0.17)
}

private extension View {
    func box(_ fill: Color = .panel, padding: CGFloat = 18, radius: CGFloat = 19) -> some View {
        let shape = RoundedRectangle(cornerRadius: radius)
        return self.padding(padding).frame(maxWidth: .infinity, alignment: .leading)
            .background(fill, in: shape).overlay(shape.strokeBorder(Color.edge))
    }

    func heading() -> some View {
        font(.system(.title2, design: .rounded, weight: .heavy)).accessibilityAddTraits(.isHeader)
    }
}

private typealias Course = DashboardSummary.Card
private typealias Grade = DashboardSummary.Row

private struct Snapshot {
    let summary: DashboardSummary
    let cache: DashboardCache
    let date: Date
    let lowGrades: [(course: String, row: Grade)]

    init() throws {
        guard let file = Bundle.emberGuideCore.url(forResource: "canvas_cache", withExtension: "json")
        else { throw CocoaError(.fileNoSuchFile) }
        let data = try DashboardDecoder.decode(data: Data(contentsOf: file))
        let model = try DashboardSummary.demo(data)
        cache = data
        date = data.updatedAt ?? Date()
        summary = model
        let eligible = model.cards.flatMap { course in
            course.rows.filter(\.needsReview).map { (course: course.name, row: $0) }
        }
        lowGrades = model.reviewIDs.compactMap { id in eligible.first { $0.row.id == id } }
    }

    func formatted(_ pattern: String, date value: Date? = nil) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(identifier: "America/Los_Angeles")
        formatter.dateFormat = pattern
        return formatter.string(from: value ?? date)
    }
}

private enum Destination: String, CaseIterable {
    case dashboard = "Dashboard", work = "Upcoming", todo = "To-do list", grades = "Grades"
}

private struct Dashboard: View {
    @State private var snapshot = try? Snapshot()
    @State private var selectedCourse: Course?
    @State private var showAll = false
    @State private var reviewed = Set(UserDefaults.standard.stringArray(forKey: "emberguide.demo.reviews") ?? [])
    @Environment(\.dynamicTypeSize) private var textSize

    var body: some View {
        ZStack {
            LinearGradient(colors: [.panel, .ink, .ink], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            if let snapshot {
                GeometryReader { bounds in
                    let wide = bounds.size.width >= 680 && !textSize.isAccessibilitySize
                    ScrollViewReader { proxy in
                        ScrollView {
                            VStack(spacing: 18) {
                                navigation(wide, proxy).id(Destination.dashboard)
                                welcome(snapshot)
                                grades(snapshot, wide: wide)
                                upcoming(snapshot, wide: wide).id(Destination.work)
                                reviews(snapshot)
                                notes(snapshot).id(Destination.todo)
                                assignments(snapshot).id(Destination.grades)
                            }
                            .frame(maxWidth: 1080)
                            .padding(.horizontal, wide ? 24 : 16).padding(.vertical, 12)
                            .frame(maxWidth: .infinity)
                        }
                    }
                }
                .sheet(item: $selectedCourse) { course in
                        NavigationStack {
                            ScrollView {
                                VStack(alignment: .leading, spacing: 14) {
                                    GradeTile(course: course)
                                    Text("Assignment grades").heading()
                                    ForEach(course.rows, id: \.id) { row in
                                        gradeRow(row, subtitle: String(row.date.prefix(10)))
                                    }
                                }.padding()
                            }
                            .background(Color.ink)
                            .navigationTitle(course.name)
                            .navigationBarTitleDisplayMode(.inline)
                            .toolbar {
                                Button("Done") { selectedCourse = nil }
                            }
                        }
                }
            } else {
                ContentUnavailableView("Couldn’t load the demo", systemImage: "exclamationmark.triangle")
            }
        }
        .fontDesign(.rounded)
        .foregroundStyle(Color(red: 0.96, green: 0.95, blue: 1))
    }

    private func navigation(_ wide: Bool, _ proxy: ScrollViewProxy) -> some View {
        let links = ForEach(Destination.allCases, id: \.self) { destination in
            Button(destination.rawValue) {
                withAnimation { proxy.scrollTo(destination, anchor: .top) }
            }.frame(minHeight: 44)
        }
        return HStack(spacing: 18) {
            HStack(spacing: 9) {
                Image("Ember").resizable().frame(width: 34, height: 34).accessibilityHidden(true)
                Text("EmberGuide").font(.headline)
            }
            Spacer(minLength: 0)
            if wide {
                links.font(.subheadline.bold()).buttonStyle(.plain)
            } else {
                Menu { links } label: {
                    Image(systemName: "line.3.horizontal").font(.title2).frame(width: 44, height: 44)
                }.accessibilityLabel("Navigation")
            }
        }.padding(.horizontal, 10).box(.ink, padding: 6, radius: 15)
    }

    private func welcome(_ data: Snapshot) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 7) {
                Text(data.summary.greeting).font(.system(.largeTitle, design: .rounded, weight: .black))
                    .fixedSize(horizontal: false, vertical: true).accessibilityAddTraits(.isHeader)
                Text(data.formatted("EEEE, MMMM d") + " · Offline demo").foregroundStyle(Color.muted)
            }
            Spacer()
            if !textSize.isAccessibilitySize {
                VStack {
                    Text(data.formatted("MMM").uppercased()).font(.caption.bold()).tracking(2).foregroundStyle(Color.lavender)
                    Text(data.formatted("d")).font(.largeTitle.bold())
                }
                .frame(width: 76, height: 80)
                .background(.white.opacity(0.05), in: RoundedRectangle(cornerRadius: 13))
                .accessibilityHidden(true)
            }
        }
        .padding(22)
        .background {
            Canvas { context, size in
                var lines = Path()
                for x in stride(from: CGFloat.zero, through: size.width + size.height, by: 30) {
                    lines.move(to: CGPoint(x: x, y: 0))
                    lines.addLine(to: CGPoint(x: x - size.height, y: size.height))
                }
                context.stroke(lines, with: .color(.lavender.opacity(0.07)), lineWidth: 1)
            }
            .background(LinearGradient(colors: [.lavender.opacity(0.07), .ink], startPoint: .leading, endPoint: .trailing))
            .clipShape(RoundedRectangle(cornerRadius: 19))
        }.box(padding: 0)
    }

    private func grades(_ data: Snapshot, wide: Bool) -> some View {
        let count = textSize >= .xxLarge ? 1 : (wide ? 3 : 2)
        return VStack(alignment: .leading, spacing: 12) {
            Text("GRADE SNAPSHOT").font(.caption.bold()).tracking(1.4).foregroundStyle(Color.muted)
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: count), spacing: 10) {
                ForEach(data.summary.cards, id: \.id) { course in
                    Button { selectedCourse = course } label: { GradeTile(course: course) }
                        .buttonStyle(.plain)
                }
            }
        }.box(padding: 14)
    }

    private func upcoming(_ data: Snapshot, wide: Bool) -> some View {
        let work = data.summary.nextWork
        return VStack(alignment: .leading, spacing: 12) {
            Text("What to Do Next").heading()
            Text("Incomplete work, ordered by urgency.").foregroundStyle(Color.muted)
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), alignment: .topLeading), count: wide ? 3 : 1), spacing: 12) {
                ForEach(0..<(showAll ? work.count : min(3, work.count)), id: \.self) { index in
                    let item = work[index]
                    let due = ISO8601DateFormatter().date(from: item["due"] ?? "")
                    let priority = item["priority"]
                    let label = priority == "1" ? "Due today" : priority == "2" ? "Due tomorrow" : data.formatted("EEEE, MMMM d", date: due)
                    let color: Color = priority == "1" ? .orange : priority == "2" ? .blue : .lavender
                    VStack(alignment: .leading, spacing: 10) {
                        Text(label.uppercased()).font(.caption2.bold()).tracking(0.6)
                            .foregroundStyle(color).padding(8).background(color.opacity(0.13), in: Capsule())
                        Text(item["name"] ?? "").font(.headline)
                        Text((item["course"] ?? "") + " · " + data.formatted("h:mm a", date: due))
                            .font(.subheadline).foregroundStyle(Color.muted)
                    }.frame(minHeight: 112, alignment: .topLeading).box(.ink, padding: 14, radius: 13)
                }
            }
            if work.count > 3 {
                Button {
                    withAnimation { showAll.toggle() }
                } label: {
                    Label(showAll ? "Show fewer" : "\(work.count - 3) more assignment\(work.count == 4 ? "" : "s") this week",
                          systemImage: showAll ? "chevron.up" : "chevron.down")
                }.frame(minHeight: 44)
            }
        }.box()
    }

    private func reviews(_ data: Snapshot) -> some View {
        let pending = data.lowGrades.filter { !reviewed.contains($0.row.reviewKey) }
        return VStack(alignment: .leading, spacing: 14) {
            Text("Unreviewed Grades (\(pending.count))").heading()
            Text("Grades below 70% stay here until reviewed. A changed score requires another review.")
                .font(.subheadline).foregroundStyle(Color.muted)
            if pending.isEmpty { Text("No unreviewed grades below 70%.") }
            ForEach(pending, id: \.row.id) { entry in
                gradeRow(entry.row, subtitle: entry.course + " · " + entry.row.date.prefix(10))
            }
        }.box()
    }

    private func gradeRow(_ row: Grade, subtitle: String) -> some View {
        let done = reviewed.contains(row.reviewKey)
        let layout = textSize >= .xxLarge ? AnyLayout(VStackLayout(alignment: .leading)) : AnyLayout(HStackLayout())
        return layout {
            VStack(alignment: .leading, spacing: 6) {
                Text(row.name).font(.headline)
                Text(subtitle).font(.caption).foregroundStyle(Color.muted)
            }.frame(maxWidth: .infinity, alignment: .leading)
            VStack(alignment: .trailing) {
                Text(GradeNumber.text(row.score) + " / " + GradeNumber.text(row.possible) + (row.percentageLabel.map { " · " + $0 } ?? ""))
                    .font(.subheadline.bold()).monospacedDigit()
                if row.needsReview {
                    Button(done ? "Reviewed" : "Mark reviewed") {
                        if done { reviewed.remove(row.reviewKey) } else { reviewed.insert(row.reviewKey) }
                        UserDefaults.standard.set(Array(reviewed), forKey: "emberguide.demo.reviews")
                    }
                    .buttonStyle(.bordered).tint(done ? .mint : .pink)
                    .accessibilityLabel((done ? "Mark unreviewed, " : "Mark reviewed, ") + row.name)
                }
            }
        }.box(.ink, padding: 12, radius: 12)
    }

    private func notes(_ data: Snapshot) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("To-do list").heading()
            ForEach(data.cache.todo) { note in
                if let item = note.plannable {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(item.title).font(.headline)
                        Text(data.cache.courseNames[String(item.courseId)] ?? "").foregroundStyle(Color.muted)
                    }
                }
            }
        }.box()
    }

    private func assignments(_ data: Snapshot) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Assignment grades").heading()
            ForEach(data.summary.cards, id: \.id) { course in
                Button {
                    selectedCourse = course
                } label: {
                    HStack {
                        Text(course.icon + " " + course.name)
                        Spacer()
                        Text(GradeNumber.text(course.percent) + "%").bold()
                        Image(systemName: "chevron.right").foregroundStyle(Color.muted)
                    }.frame(minHeight: 44).contentShape(Rectangle())
                }.buttonStyle(.plain)
            }
        }.box()
    }
}

private struct GradeTile: View {
    let course: Course
    private var score: some View {
        HStack(spacing: 8) {
            Text("\(Int(course.percent.rounded()))%").font(.title2.bold())
            Text(course.letter).font(.headline).foregroundStyle(color)
                .padding(.horizontal, 8).padding(.vertical, 4)
                .background(color.opacity(0.14), in: RoundedRectangle(cornerRadius: 8))
        }
    }
    private var color: Color {
        switch course.letter.first {
        case "A": return .mint
        case "B": return Color(red: 0.35, green: 0.68, blue: 1)
        case "C": return Color(red: 1, green: 0.79, blue: 0.36)
        default: return .pink
        }
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ViewThatFits(in: .horizontal) {
                HStack {
                    Text(course.name).font(.subheadline.bold()).fixedSize()
                    Spacer(minLength: 8)
                    score.fixedSize()
                }
                VStack(alignment: .leading, spacing: 8) {
                    Text(course.name).font(.subheadline.bold())
                    score
                }
            }
            ProgressView(value: min(100, max(0, course.percent)), total: 100).tint(color)
                .accessibilityHidden(true)
        }.box(.ink, padding: 13, radius: 13).accessibilityElement(children: .combine)
    }
}
