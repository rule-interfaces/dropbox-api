import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgIntegrationDisconnected: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgIntegrationDisconnected.Tag

        public init() {
            self.tag = .integrationDisconnected
        }

        private init(tag: Dropbox.TeamLogEventTypeArgIntegrationDisconnected.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgIntegrationDisconnected.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgIntegrationDisconnected {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationDisconnected = "integration_disconnected"
    }
}
