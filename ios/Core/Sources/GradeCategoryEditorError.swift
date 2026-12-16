import Foundation

public enum GradeCategoryEditorError {
    public static func message(mode: String, parseOK: Bool, selectionOK: Bool, valid: Bool) -> String? {
        guard mode == "points" || mode == "weighted" else {
            return "Choose total points or weighted categories."
        }
        if !parseOK {
            return "Each category needs a name and a numeric weight from 0 to 100."
        }
        if !selectionOK {
            return "Select a valid assignment category."
        }
        if !valid {
            return "Use unique category names (1-80 characters) and weights from 0 to 100 totaling at most 100. Weighted grading needs a positive weight."
        }
        return nil
    }
}
