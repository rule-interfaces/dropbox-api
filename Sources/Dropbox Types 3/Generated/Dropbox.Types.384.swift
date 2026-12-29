import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashAdminRemovedOrgWideConnector: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashAdminRemovedOrgWideConnector.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashAdminRemovedOrgWideConnector
        }

        private init(tag: Dropbox.TeamLogEventTypeDashAdminRemovedOrgWideConnector.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashAdminRemovedOrgWideConnector.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashAdminRemovedOrgWideConnector {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAdminRemovedOrgWideConnector = "dash_admin_removed_org_wide_connector"
    }
}
