import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAccountCaptureNotificationTypeProactiveWarningNotification: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAccountCaptureNotificationTypeProactiveWarningNotification.Tag

        public init() {
            self.tag = .proactiveWarningNotification
        }

        private init(tag: Dropbox.TeamLogAccountCaptureNotificationTypeProactiveWarningNotification.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAccountCaptureNotificationTypeProactiveWarningNotification.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAccountCaptureNotificationTypeProactiveWarningNotification {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case proactiveWarningNotification = "proactive_warning_notification"
    }
}
