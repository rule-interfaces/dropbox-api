import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcasePostComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcasePostComment.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcasePostComment
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcasePostComment.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcasePostComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcasePostComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcasePostComment = "showcase_post_comment"
    }
}
