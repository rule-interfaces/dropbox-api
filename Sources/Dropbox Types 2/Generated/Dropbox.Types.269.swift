import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsIntegrationConnectedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsIntegrationConnectedDetails.Tag
        public var integrationName: String

        public init(integrationName: String) {
            self.integrationName = integrationName
            self.tag = .integrationConnectedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsIntegrationConnectedDetails.Tag, integrationName: String) {
            self.tag = tag
            self.integrationName = integrationName
        }
    }
}

extension Dropbox.TeamLogEventDetailsIntegrationConnectedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsIntegrationConnectedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationConnectedDetails = "integration_connected_details"
    }
}
