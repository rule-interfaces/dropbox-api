import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashAdminRemovedOrgWideConnector: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashAdminRemovedOrgWideConnector.Tag

        public init() {
            self.tag = .dashAdminRemovedOrgWideConnector
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashAdminRemovedOrgWideConnector.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashAdminRemovedOrgWideConnector.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashAdminRemovedOrgWideConnector {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAdminRemovedOrgWideConnector = "dash_admin_removed_org_wide_connector"
    }
}
