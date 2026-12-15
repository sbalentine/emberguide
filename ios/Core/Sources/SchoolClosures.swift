import Foundation
public enum SchoolClosures {
    public static func matches(_ title: String) -> Bool {
        let patterns = [
            #"\b(no[\s-]+school|schools?\s+(?:is\s+|are\s+)?closed|district\s+closed|non[\s-]?student(?:\s+(?:attendance|day))?|(?:staff|teacher)\s+(?:development|work[\s-]?day|in[\s-]?service)|(?:winter|spring|fall|autumn|summer|thanksgiving|holiday|mid[\s-]?winter)\s+(?:break|recess))\b"#,
            #"^\s*(?:(?:labor|memorial|veterans?|presidents?|independence)\s+day|martin\s+luther\s+king(?:\s+jr\.?)?\s+day|thanksgiving(?:\s+day)?|christmas(?:\s+day)?|new\s+year'?s?\s+day|holiday)(?:\s*[-:(]?\s*(?:holiday|observed)\)?)?\s*$"#
        ]
        return patterns.contains { title.range(of:$0, options:[.regularExpression,.caseInsensitive]) != nil }
    }
}
