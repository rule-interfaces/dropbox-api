import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashAdminDisabledConnectorDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashAdminDisabledConnectorDetails.Tag
        public var connectorName: String
        public var connectorStatus: Dropbox.TeamLogDashConnectorStatus?

        public init(connectorName: String, connectorStatus: Dropbox.TeamLogDashConnectorStatus? = nil) {
            self.connectorName = connectorName
            self.connectorStatus = connectorStatus
            self.tag = .dashAdminDisabledConnectorDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashAdminDisabledConnectorDetails.Tag, connectorName: String, connectorStatus: Dropbox.TeamLogDashConnectorStatus?) {
            self.tag = tag
            self.connectorName = connectorName
            self.connectorStatus = connectorStatus
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashAdminDisabledConnectorDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashAdminDisabledConnectorDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAdminDisabledConnectorDetails = "dash_admin_disabled_connector_details"
    }
}
