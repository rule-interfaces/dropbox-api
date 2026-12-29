import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAccountCaptureNotificationEmailsSent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAccountCaptureNotificationEmailsSent.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .accountCaptureNotificationEmailsSent
        }

        private init(tag: Dropbox.TeamLogEventTypeAccountCaptureNotificationEmailsSent.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAccountCaptureNotificationEmailsSent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAccountCaptureNotificationEmailsSent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountCaptureNotificationEmailsSent = "account_capture_notification_emails_sent"
    }
}
