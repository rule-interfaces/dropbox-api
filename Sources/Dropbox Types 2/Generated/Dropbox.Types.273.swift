import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileEditCommentDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileEditCommentDetails.Tag
        public var previousCommentText: String
        public var commentText: String?

        public init(previousCommentText: String, commentText: String? = nil) {
            self.previousCommentText = previousCommentText
            self.commentText = commentText
            self.tag = .fileEditCommentDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileEditCommentDetails.Tag, previousCommentText: String, commentText: String?) {
            self.tag = tag
            self.previousCommentText = previousCommentText
            self.commentText = commentText
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileEditCommentDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileEditCommentDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileEditCommentDetails = "file_edit_comment_details"
    }
}
