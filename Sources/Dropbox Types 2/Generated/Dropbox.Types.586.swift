import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAdminAlertingTriggeredAlert: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAdminAlertingTriggeredAlert.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .adminAlertingTriggeredAlert
        }

        private init(tag: Dropbox.TeamLogEventTypeAdminAlertingTriggeredAlert.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAdminAlertingTriggeredAlert.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAdminAlertingTriggeredAlert {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminAlertingTriggeredAlert = "admin_alerting_triggered_alert"
    }
}
