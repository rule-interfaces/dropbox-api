import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashAdminEnabledConnector: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashAdminEnabledConnector.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashAdminEnabledConnector
        }

        private init(tag: Dropbox.TeamLogEventTypeDashAdminEnabledConnector.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashAdminEnabledConnector.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashAdminEnabledConnector {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAdminEnabledConnector = "dash_admin_enabled_connector"
    }
}
