import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAdminAlertingTriggeredAlert: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAdminAlertingTriggeredAlert.Tag

        public init() {
            self.tag = .adminAlertingTriggeredAlert
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAdminAlertingTriggeredAlert.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAdminAlertingTriggeredAlert.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAdminAlertingTriggeredAlert {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminAlertingTriggeredAlert = "admin_alerting_triggered_alert"
    }
}
