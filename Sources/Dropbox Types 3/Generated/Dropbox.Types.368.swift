import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeIntegrationDisconnected: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeIntegrationDisconnected.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .integrationDisconnected
        }

        private init(tag: Dropbox.TeamLogEventTypeIntegrationDisconnected.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeIntegrationDisconnected.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeIntegrationDisconnected {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationDisconnected = "integration_disconnected"
    }
}
