import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAdminAlertingAlertStateChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAdminAlertingAlertStateChanged.Tag

        public init() {
            self.tag = .adminAlertingAlertStateChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAdminAlertingAlertStateChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAdminAlertingAlertStateChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAdminAlertingAlertStateChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminAlertingAlertStateChanged = "admin_alerting_alert_state_changed"
    }
}
