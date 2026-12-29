import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseUnresolveComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseUnresolveComment.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseUnresolveComment
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseUnresolveComment.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseUnresolveComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseUnresolveComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseUnresolveComment = "showcase_unresolve_comment"
    }
}
