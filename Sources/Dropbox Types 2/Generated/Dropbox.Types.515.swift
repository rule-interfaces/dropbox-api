import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsShowcaseResolveCommentDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsShowcaseResolveCommentDetails.Tag
        public var eventUuid: String
        public var commentText: String?

        public init(eventUuid: String, commentText: String? = nil) {
            self.eventUuid = eventUuid
            self.commentText = commentText
            self.tag = .showcaseResolveCommentDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsShowcaseResolveCommentDetails.Tag, eventUuid: String, commentText: String?) {
            self.tag = tag
            self.eventUuid = eventUuid
            self.commentText = commentText
        }
    }
}

extension Dropbox.TeamLogEventDetailsShowcaseResolveCommentDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsShowcaseResolveCommentDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseResolveCommentDetails = "showcase_resolve_comment_details"
    }
}
