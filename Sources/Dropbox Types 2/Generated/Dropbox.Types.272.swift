import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileDeleteCommentDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileDeleteCommentDetails.Tag
        public var commentText: String?

        public init(commentText: String? = nil) {
            self.commentText = commentText
            self.tag = .fileDeleteCommentDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileDeleteCommentDetails.Tag, commentText: String?) {
            self.tag = tag
            self.commentText = commentText
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileDeleteCommentDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileDeleteCommentDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileDeleteCommentDetails = "file_delete_comment_details"
    }
}
