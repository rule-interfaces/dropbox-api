import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileLikeComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileLikeComment.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileLikeComment
        }

        private init(tag: Dropbox.TeamLogEventTypeFileLikeComment.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileLikeComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileLikeComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileLikeComment = "file_like_comment"
    }
}
