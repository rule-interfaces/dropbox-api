import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsIntegrationDisconnectedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsIntegrationDisconnectedDetails.Tag
        public var integrationName: String

        public init(integrationName: String) {
            self.integrationName = integrationName
            self.tag = .integrationDisconnectedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsIntegrationDisconnectedDetails.Tag, integrationName: String) {
            self.tag = tag
            self.integrationName = integrationName
        }
    }
}

extension Dropbox.TeamLogEventDetailsIntegrationDisconnectedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsIntegrationDisconnectedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationDisconnectedDetails = "integration_disconnected_details"
    }
}
