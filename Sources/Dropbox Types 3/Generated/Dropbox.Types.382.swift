import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashAdminDisabledConnector: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashAdminDisabledConnector.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashAdminDisabledConnector
        }

        private init(tag: Dropbox.TeamLogEventTypeDashAdminDisabledConnector.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashAdminDisabledConnector.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashAdminDisabledConnector {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAdminDisabledConnector = "dash_admin_disabled_connector"
    }
}
