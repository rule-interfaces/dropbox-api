import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsShowcaseUnresolveCommentDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsShowcaseUnresolveCommentDetails.Tag
        public var eventUuid: String
        public var commentText: String?

        public init(eventUuid: String, commentText: String? = nil) {
            self.eventUuid = eventUuid
            self.commentText = commentText
            self.tag = .showcaseUnresolveCommentDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsShowcaseUnresolveCommentDetails.Tag, eventUuid: String, commentText: String?) {
            self.tag = tag
            self.eventUuid = eventUuid
            self.commentText = commentText
        }
    }
}

extension Dropbox.TeamLogEventDetailsShowcaseUnresolveCommentDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsShowcaseUnresolveCommentDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseUnresolveCommentDetails = "showcase_unresolve_comment_details"
    }
}
