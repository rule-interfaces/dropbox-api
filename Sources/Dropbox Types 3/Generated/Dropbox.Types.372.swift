import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileEditComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileEditComment.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileEditComment
        }

        private init(tag: Dropbox.TeamLogEventTypeFileEditComment.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileEditComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileEditComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileEditComment = "file_edit_comment"
    }
}
