import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAdminAlertingAlertStateChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAdminAlertingAlertStateChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .adminAlertingAlertStateChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeAdminAlertingAlertStateChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAdminAlertingAlertStateChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAdminAlertingAlertStateChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminAlertingAlertStateChanged = "admin_alerting_alert_state_changed"
    }
}
