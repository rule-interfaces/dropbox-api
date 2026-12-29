import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashRemovedConnectorDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashRemovedConnectorDetails.Tag
        public var connectorName: String
        public var connectorStatus: Dropbox.TeamLogDashConnectorStatus

        public init(connectorName: String, connectorStatus: Dropbox.TeamLogDashConnectorStatus) {
            self.connectorName = connectorName
            self.connectorStatus = connectorStatus
            self.tag = .dashRemovedConnectorDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashRemovedConnectorDetails.Tag, connectorName: String, connectorStatus: Dropbox.TeamLogDashConnectorStatus) {
            self.tag = tag
            self.connectorName = connectorName
            self.connectorStatus = connectorStatus
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashRemovedConnectorDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashRemovedConnectorDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashRemovedConnectorDetails = "dash_removed_connector_details"
    }
}
