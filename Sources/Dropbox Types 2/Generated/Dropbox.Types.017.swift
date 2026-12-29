import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileUnlikeComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileUnlikeComment.Tag

        public init() {
            self.tag = .fileUnlikeComment
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileUnlikeComment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileUnlikeComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileUnlikeComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileUnlikeComment = "file_unlike_comment"
    }
}
