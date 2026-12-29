import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashAddedConnector: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashAddedConnector.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashAddedConnector
        }

        private init(tag: Dropbox.TeamLogEventTypeDashAddedConnector.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashAddedConnector.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashAddedConnector {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAddedConnector = "dash_added_connector"
    }
}
