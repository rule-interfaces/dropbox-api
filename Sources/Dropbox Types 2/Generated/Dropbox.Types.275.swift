import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileResolveCommentDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileResolveCommentDetails.Tag
        public var commentText: String?

        public init(commentText: String? = nil) {
            self.commentText = commentText
            self.tag = .fileResolveCommentDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileResolveCommentDetails.Tag, commentText: String?) {
            self.tag = tag
            self.commentText = commentText
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileResolveCommentDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileResolveCommentDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileResolveCommentDetails = "file_resolve_comment_details"
    }
}
