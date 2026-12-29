import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgShowcasePostComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgShowcasePostComment.Tag

        public init() {
            self.tag = .showcasePostComment
        }

        private init(tag: Dropbox.TeamLogEventTypeArgShowcasePostComment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgShowcasePostComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgShowcasePostComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcasePostComment = "showcase_post_comment"
    }
}
