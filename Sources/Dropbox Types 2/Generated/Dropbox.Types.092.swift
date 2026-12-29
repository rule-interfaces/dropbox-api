import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAccountCaptureNotificationEmailsSent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAccountCaptureNotificationEmailsSent.Tag

        public init() {
            self.tag = .accountCaptureNotificationEmailsSent
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAccountCaptureNotificationEmailsSent.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAccountCaptureNotificationEmailsSent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAccountCaptureNotificationEmailsSent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountCaptureNotificationEmailsSent = "account_capture_notification_emails_sent"
    }
}
