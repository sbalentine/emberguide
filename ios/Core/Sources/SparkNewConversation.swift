import Foundation

public enum SparkNewConversation {
    public static func metadata(id: String, stamp: String) -> [String: String] {
        var fields: [String: String] = [:]
        fields["id"] = id
        fields["title"] = "New conversation"
        fields["title_source"] = "pending"
        fields["created_at"] = stamp
        fields["updated_at"] = stamp
        return fields
    }
}
