import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgShowcaseUnresolveComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgShowcaseUnresolveComment.Tag

        public init() {
            self.tag = .showcaseUnresolveComment
        }

        private init(tag: Dropbox.TeamLogEventTypeArgShowcaseUnresolveComment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgShowcaseUnresolveComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgShowcaseUnresolveComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseUnresolveComment = "showcase_unresolve_comment"
    }
}
