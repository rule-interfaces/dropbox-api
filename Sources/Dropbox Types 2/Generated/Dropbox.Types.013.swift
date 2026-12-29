import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileDeleteComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileDeleteComment.Tag

        public init() {
            self.tag = .fileDeleteComment
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileDeleteComment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileDeleteComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileDeleteComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileDeleteComment = "file_delete_comment"
    }
}
