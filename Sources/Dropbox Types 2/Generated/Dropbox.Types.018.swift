import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileUnresolveComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileUnresolveComment.Tag

        public init() {
            self.tag = .fileUnresolveComment
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileUnresolveComment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileUnresolveComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileUnresolveComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileUnresolveComment = "file_unresolve_comment"
    }
}
