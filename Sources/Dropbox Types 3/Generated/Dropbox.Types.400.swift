import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashRemovedConnector: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashRemovedConnector.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashRemovedConnector
        }

        private init(tag: Dropbox.TeamLogEventTypeDashRemovedConnector.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashRemovedConnector.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashRemovedConnector {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashRemovedConnector = "dash_removed_connector"
    }
}
