import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileDeleteComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileDeleteComment.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileDeleteComment
        }

        private init(tag: Dropbox.TeamLogEventTypeFileDeleteComment.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileDeleteComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileDeleteComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileDeleteComment = "file_delete_comment"
    }
}
