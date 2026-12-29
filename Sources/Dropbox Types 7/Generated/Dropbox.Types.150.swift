import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAccountCaptureNotificationEmailsSentDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAccountCaptureNotificationEmailsSentDetails.Tag
        public var domainName: String
        public var notificationType: Dropbox.TeamLogAccountCaptureNotificationType?

        public init(domainName: String, notificationType: Dropbox.TeamLogAccountCaptureNotificationType? = nil) {
            self.domainName = domainName
            self.notificationType = notificationType
            self.tag = .accountCaptureNotificationEmailsSentDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsAccountCaptureNotificationEmailsSentDetails.Tag, domainName: String, notificationType: Dropbox.TeamLogAccountCaptureNotificationType?) {
            self.tag = tag
            self.domainName = domainName
            self.notificationType = notificationType
        }
    }
}

extension Dropbox.TeamLogEventDetailsAccountCaptureNotificationEmailsSentDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAccountCaptureNotificationEmailsSentDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountCaptureNotificationEmailsSentDetails = "account_capture_notification_emails_sent_details"
    }
}
