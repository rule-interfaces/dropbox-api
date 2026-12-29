import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAdminAlertingChangedAlertConfig: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAdminAlertingChangedAlertConfig.Tag

        public init() {
            self.tag = .adminAlertingChangedAlertConfig
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAdminAlertingChangedAlertConfig.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAdminAlertingChangedAlertConfig.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAdminAlertingChangedAlertConfig {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminAlertingChangedAlertConfig = "admin_alerting_changed_alert_config"
    }
}
