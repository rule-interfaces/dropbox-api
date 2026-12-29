import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperDocAddCommentDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperDocAddCommentDetails.Tag
        public var eventUuid: String
        public var commentText: String?

        public init(eventUuid: String, commentText: String? = nil) {
            self.eventUuid = eventUuid
            self.commentText = commentText
            self.tag = .paperDocAddCommentDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperDocAddCommentDetails.Tag, eventUuid: String, commentText: String?) {
            self.tag = tag
            self.eventUuid = eventUuid
            self.commentText = commentText
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperDocAddCommentDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperDocAddCommentDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocAddCommentDetails = "paper_doc_add_comment_details"
    }
}
