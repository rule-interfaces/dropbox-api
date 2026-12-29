import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashAdminAddedOrgWideConnectorDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashAdminAddedOrgWideConnectorDetails.Tag
        public var connectorName: String
        public var connectorStatus: Dropbox.TeamLogDashConnectorStatus

        public init(connectorName: String, connectorStatus: Dropbox.TeamLogDashConnectorStatus) {
            self.connectorName = connectorName
            self.connectorStatus = connectorStatus
            self.tag = .dashAdminAddedOrgWideConnectorDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashAdminAddedOrgWideConnectorDetails.Tag, connectorName: String, connectorStatus: Dropbox.TeamLogDashConnectorStatus) {
            self.tag = tag
            self.connectorName = connectorName
            self.connectorStatus = connectorStatus
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashAdminAddedOrgWideConnectorDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashAdminAddedOrgWideConnectorDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAdminAddedOrgWideConnectorDetails = "dash_admin_added_org_wide_connector_details"
    }
}
