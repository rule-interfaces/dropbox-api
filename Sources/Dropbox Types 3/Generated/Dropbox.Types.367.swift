import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeIntegrationConnected: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeIntegrationConnected.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .integrationConnected
        }

        private init(tag: Dropbox.TeamLogEventTypeIntegrationConnected.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeIntegrationConnected.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeIntegrationConnected {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationConnected = "integration_connected"
    }
}
