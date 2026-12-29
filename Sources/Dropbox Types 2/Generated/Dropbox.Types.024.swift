import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashAdminDisabledConnector: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashAdminDisabledConnector.Tag

        public init() {
            self.tag = .dashAdminDisabledConnector
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashAdminDisabledConnector.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashAdminDisabledConnector.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashAdminDisabledConnector {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAdminDisabledConnector = "dash_admin_disabled_connector"
    }
}
