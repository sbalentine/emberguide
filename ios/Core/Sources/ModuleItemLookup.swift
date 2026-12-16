import Foundation
public enum ModuleItemLookup {
    public static func position(modules: [[String]], id: String) -> [Int]? {
        for (moduleIndex, module) in modules.enumerated() {
            for (itemIndex, item) in module.enumerated() {
                if item == id {
                    return [moduleIndex, itemIndex]
                }
            }
        }
        return nil
    }
}
