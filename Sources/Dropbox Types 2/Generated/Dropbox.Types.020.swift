import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashAddedConnector: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashAddedConnector.Tag

        public init() {
            self.tag = .dashAddedConnector
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashAddedConnector.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashAddedConnector.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashAddedConnector {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAddedConnector = "dash_added_connector"
    }
}
