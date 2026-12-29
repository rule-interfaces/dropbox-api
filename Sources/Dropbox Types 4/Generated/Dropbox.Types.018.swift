import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeUserTagsAdded: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeUserTagsAdded.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .userTagsAdded
        }

        private init(tag: Dropbox.TeamLogEventTypeUserTagsAdded.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeUserTagsAdded.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeUserTagsAdded {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userTagsAdded = "user_tags_added"
    }
}
