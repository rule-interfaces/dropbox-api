import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileChangeCommentSubscriptionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileChangeCommentSubscriptionDetails.Tag
        public var newValue: Dropbox.TeamLogFileCommentNotificationPolicy
        public var previousValue: Dropbox.TeamLogFileCommentNotificationPolicy?

        public init(newValue: Dropbox.TeamLogFileCommentNotificationPolicy, previousValue: Dropbox.TeamLogFileCommentNotificationPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .fileChangeCommentSubscriptionDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsFileChangeCommentSubscriptionDetails.Tag,
            newValue: Dropbox.TeamLogFileCommentNotificationPolicy,
            previousValue: Dropbox.TeamLogFileCommentNotificationPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileChangeCommentSubscriptionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileChangeCommentSubscriptionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileChangeCommentSubscriptionDetails = "file_change_comment_subscription_details"
    }
}
