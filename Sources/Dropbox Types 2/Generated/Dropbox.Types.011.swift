import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileAddComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileAddComment.Tag

        public init() {
            self.tag = .fileAddComment
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileAddComment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileAddComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileAddComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileAddComment = "file_add_comment"
    }
}
