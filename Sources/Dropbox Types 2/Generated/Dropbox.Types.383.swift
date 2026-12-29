import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperDocDeleteCommentDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperDocDeleteCommentDetails.Tag
        public var eventUuid: String
        public var commentText: String?

        public init(eventUuid: String, commentText: String? = nil) {
            self.eventUuid = eventUuid
            self.commentText = commentText
            self.tag = .paperDocDeleteCommentDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperDocDeleteCommentDetails.Tag, eventUuid: String, commentText: String?) {
            self.tag = tag
            self.eventUuid = eventUuid
            self.commentText = commentText
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperDocDeleteCommentDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperDocDeleteCommentDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocDeleteCommentDetails = "paper_doc_delete_comment_details"
    }
}
