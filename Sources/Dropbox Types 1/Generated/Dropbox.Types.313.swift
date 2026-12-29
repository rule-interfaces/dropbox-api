import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashConnectorToolsCallDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashConnectorToolsCallDetails.Tag
        public var connectorName: String
        public var toolName: String
        public var surface: String?

        public init(connectorName: String, toolName: String, surface: String? = nil) {
            self.connectorName = connectorName
            self.toolName = toolName
            self.surface = surface
            self.tag = .dashConnectorToolsCallDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashConnectorToolsCallDetails.Tag, connectorName: String, toolName: String, surface: String?) {
            self.tag = tag
            self.connectorName = connectorName
            self.toolName = toolName
            self.surface = surface
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashConnectorToolsCallDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashConnectorToolsCallDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashConnectorToolsCallDetails = "dash_connector_tools_call_details"
    }
}
