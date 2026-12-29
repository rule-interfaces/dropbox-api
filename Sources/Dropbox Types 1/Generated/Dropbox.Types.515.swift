import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAccountCaptureNotificationTypeActionableNotification: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAccountCaptureNotificationTypeActionableNotification.Tag

        public init() {
            self.tag = .actionableNotification
        }

        private init(tag: Dropbox.TeamLogAccountCaptureNotificationTypeActionableNotification.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAccountCaptureNotificationTypeActionableNotification.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAccountCaptureNotificationTypeActionableNotification {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case actionableNotification = "actionable_notification"
    }
}
