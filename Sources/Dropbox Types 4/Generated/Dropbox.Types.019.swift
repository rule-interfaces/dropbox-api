import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeUserTagsRemoved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeUserTagsRemoved.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .userTagsRemoved
        }

        private init(tag: Dropbox.TeamLogEventTypeUserTagsRemoved.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeUserTagsRemoved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeUserTagsRemoved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userTagsRemoved = "user_tags_removed"
    }
}
