import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileAddCommentDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileAddCommentDetails.Tag
        public var commentText: String?

        public init(commentText: String? = nil) {
            self.commentText = commentText
            self.tag = .fileAddCommentDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileAddCommentDetails.Tag, commentText: String?) {
            self.tag = tag
            self.commentText = commentText
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileAddCommentDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileAddCommentDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileAddCommentDetails = "file_add_comment_details"
    }
}
