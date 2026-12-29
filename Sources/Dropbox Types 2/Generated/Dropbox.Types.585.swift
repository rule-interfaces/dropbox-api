import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAdminAlertingChangedAlertConfig: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAdminAlertingChangedAlertConfig.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .adminAlertingChangedAlertConfig
        }

        private init(tag: Dropbox.TeamLogEventTypeAdminAlertingChangedAlertConfig.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAdminAlertingChangedAlertConfig.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAdminAlertingChangedAlertConfig {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminAlertingChangedAlertConfig = "admin_alerting_changed_alert_config"
    }
}
