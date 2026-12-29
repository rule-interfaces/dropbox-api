import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileUnresolveCommentDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileUnresolveCommentDetails.Tag
        public var commentText: String?

        public init(commentText: String? = nil) {
            self.commentText = commentText
            self.tag = .fileUnresolveCommentDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileUnresolveCommentDetails.Tag, commentText: String?) {
            self.tag = tag
            self.commentText = commentText
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileUnresolveCommentDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileUnresolveCommentDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileUnresolveCommentDetails = "file_unresolve_comment_details"
    }
}
