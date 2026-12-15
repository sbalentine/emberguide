public enum CalendarBlocks {
    public static func events(_ lines: [String]) -> [[String]] {
        var sections: [[String]] = []
        var current: [String]? = nil
        for line in lines {
            if line == "BEGIN:VEVENT" {
                current = []
            } else if line == "END:VEVENT" {
                if let block = current {
                    sections.append(block)
                }
                current = nil
            } else if var block = current {
                block.append(line)
                current = block
            }
        }
        return sections
    }
}
