import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashAdminEnabledConnector: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashAdminEnabledConnector.Tag

        public init() {
            self.tag = .dashAdminEnabledConnector
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashAdminEnabledConnector.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashAdminEnabledConnector.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashAdminEnabledConnector {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAdminEnabledConnector = "dash_admin_enabled_connector"
    }
}
