import Foundation
public enum SparkNoteBudget {
    public static func valid(student: String, notes: [String], perNote: Int, total: Int) -> Bool {
        guard notes.count <= 100 else { return false }
        let studentCount = student.unicodeScalars.count
        guard studentCount <= perNote else { return false }
        var noteTotal = 0
        for note in notes {
            let noteCount = note.unicodeScalars.count
            guard noteCount <= perNote else { return false }
            noteTotal += noteCount
        }
        return studentCount + noteTotal <= total
    }
}
