import Foundation

public struct Profile: Codable, Equatable {
    public let id: Int
    public let name: String
    public let shortName: String

    enum CodingKeys: String, CodingKey {
        case id, name
        case shortName = "short_name"
    }
}

public struct Course: Codable, Equatable, Identifiable {
    public let id: Int
    public let name: String
    public let courseCode: String?

    enum CodingKeys: String, CodingKey {
        case id, name
        case courseCode = "course_code"
    }
}

public struct Assignment: Codable, Equatable, Identifiable {
    public let id: Int
    public let courseId: Int
    public let name: String
    public let description: String?
    public let dueAt: Date?
    public let htmlUrl: String?
    public let pointsPossible: Double?
    public let omitFromFinalGrade: Bool?

    enum CodingKeys: String, CodingKey {
        case id, name, description
        case courseId = "course_id"
        case dueAt = "due_at"
        case htmlUrl = "html_url"
        case pointsPossible = "points_possible"
        case omitFromFinalGrade = "omit_from_final_grade"
    }
}

public struct Submission: Codable, Equatable, Identifiable {
    public let id: Int
    public let assignmentId: Int
    public let score: Double?
    public let gradedAt: Date?
    public let submittedAt: Date?
    public let workflowState: String?
    public let missing: Bool?
    public let late: Bool?
    public let excused: Bool?
    public let assignment: Assignment?
    public let submissionComments: [SubmissionComment]?

    enum CodingKeys: String, CodingKey {
        case id
        case assignmentId = "assignment_id"
        case score
        case gradedAt = "graded_at"
        case submittedAt = "submitted_at"
        case workflowState = "workflow_state"
        case missing, late, excused
        case assignment
        case submissionComments = "submission_comments"
    }
}

public struct SubmissionComment: Codable, Equatable, Identifiable {
    public let id: Int
    public let authorId: Int?
    public let authorName: String?
    public let comment: String?
    public let createdAt: Date?
    public let htmlUrl: String?

    enum CodingKeys: String, CodingKey {
        case id, comment
        case authorId = "author_id"
        case authorName = "author_name"
        case createdAt = "created_at"
        case htmlUrl = "html_url"
    }
}

public struct GradeEntry: Codable, Equatable, Identifiable {
    public let id: Int
    public let assignmentId: Int
    public let score: Double?
    public let gradedAt: Date?
    public let workflowState: String?
    public let missing: Bool?
    public let late: Bool?
    public let excused: Bool?
    public let assignment: Assignment?
    public let submissionComments: [SubmissionComment]?

    enum CodingKeys: String, CodingKey {
        case id
        case assignmentId = "assignment_id"
        case score
        case gradedAt = "graded_at"
        case workflowState = "workflow_state"
        case missing, late, excused
        case assignment
        case submissionComments = "submission_comments"
    }
}

public struct UpcomingItem: Codable, Equatable, Identifiable {
    public let id: Int
    public let title: String
    public let startAt: Date?
    public let htmlUrl: String?
    public let assignment: Assignment?

    enum CodingKeys: String, CodingKey {
        case id, title, assignment
        case startAt = "start_at"
        case htmlUrl = "html_url"
    }
}

public struct TodoItem: Codable, Equatable, Identifiable {
    public let plannableType: String?
    public let plannable: TodoPlannable?

    public var id: Int { plannable?.id ?? 0 }

    enum CodingKeys: String, CodingKey {
        case plannableType = "plannable_type"
        case plannable
    }
}

public struct TodoPlannable: Codable, Equatable, Identifiable {
    public let id: Int
    public let courseId: Int
    public let title: String
    public let details: String?
    public let todoDate: Date?
    public let htmlUrl: String?

    enum CodingKeys: String, CodingKey {
        case id, title, details
        case courseId = "course_id"
        case todoDate = "todo_date"
        case htmlUrl = "html_url"
    }
}

public struct DashboardCache: Codable, Equatable {
    public let profile: Profile?
    public let courses: [Course]
    public let courseNames: [String: String]
    public let grades: [GradeEntry]
    public let missing: [Submission]
    public let upcoming: [UpcomingItem]
    public let todo: [TodoItem]
    public let submissions: [String: [String: Submission]]
    public let updatedAt: Date?

    enum CodingKeys: String, CodingKey {
        case profile
        case courses
        case courseNames = "course_names"
        case grades
        case missing
        case upcoming
        case todo
        case submissions
        case updatedAt = "updated_at"
    }
}
