import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileEditComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileEditComment.Tag

        public init() {
            self.tag = .fileEditComment
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileEditComment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileEditComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileEditComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileEditComment = "file_edit_comment"
    }
}
