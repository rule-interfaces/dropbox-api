import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseDeleteComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseDeleteComment.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseDeleteComment
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseDeleteComment.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseDeleteComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseDeleteComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseDeleteComment = "showcase_delete_comment"
    }
}
