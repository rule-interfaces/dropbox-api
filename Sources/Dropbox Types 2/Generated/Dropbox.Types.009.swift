import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgIntegrationConnected: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgIntegrationConnected.Tag

        public init() {
            self.tag = .integrationConnected
        }

        private init(tag: Dropbox.TeamLogEventTypeArgIntegrationConnected.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgIntegrationConnected.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgIntegrationConnected {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationConnected = "integration_connected"
    }
}
