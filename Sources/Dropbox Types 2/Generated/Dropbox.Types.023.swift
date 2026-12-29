import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashAdminAddedOrgWideConnector: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashAdminAddedOrgWideConnector.Tag

        public init() {
            self.tag = .dashAdminAddedOrgWideConnector
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashAdminAddedOrgWideConnector.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashAdminAddedOrgWideConnector.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashAdminAddedOrgWideConnector {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAdminAddedOrgWideConnector = "dash_admin_added_org_wide_connector"
    }
}
