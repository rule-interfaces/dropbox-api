import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashAdminEnabledConnectorDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashAdminEnabledConnectorDetails.Tag
        public var connectorName: String
        public var connectorStatus: Dropbox.TeamLogDashConnectorStatus?

        public init(connectorName: String, connectorStatus: Dropbox.TeamLogDashConnectorStatus? = nil) {
            self.connectorName = connectorName
            self.connectorStatus = connectorStatus
            self.tag = .dashAdminEnabledConnectorDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashAdminEnabledConnectorDetails.Tag, connectorName: String, connectorStatus: Dropbox.TeamLogDashConnectorStatus?) {
            self.tag = tag
            self.connectorName = connectorName
            self.connectorStatus = connectorStatus
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashAdminEnabledConnectorDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashAdminEnabledConnectorDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAdminEnabledConnectorDetails = "dash_admin_enabled_connector_details"
    }
}
