import Foundation

public enum SparkHistoryIdentifier {
    public static func valid(id: String) -> Bool {
        let characters = Array(id)
        guard characters.count == 36 else { return false }
        let dashPositions: Set<Int> = [8, 13, 18, 23]
        for (index, character) in characters.enumerated() {
            if dashPositions.contains(index) {
                if character != "-" { return false }
            } else if !isLowerHexDigit(character) {
                return false
            }
        }
        return true
    }

    private static func isLowerHexDigit(_ character: Character) -> Bool {
        return ("0"..."9").contains(character) || ("a"..."f").contains(character)
    }
}
