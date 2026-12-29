import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashAdminAddedOrgWideConnector: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashAdminAddedOrgWideConnector.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashAdminAddedOrgWideConnector
        }

        private init(tag: Dropbox.TeamLogEventTypeDashAdminAddedOrgWideConnector.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashAdminAddedOrgWideConnector.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashAdminAddedOrgWideConnector {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAdminAddedOrgWideConnector = "dash_admin_added_org_wide_connector"
    }
}
