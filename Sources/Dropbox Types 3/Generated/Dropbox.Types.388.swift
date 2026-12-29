import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashConnectorToolsCall: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashConnectorToolsCall.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashConnectorToolsCall
        }

        private init(tag: Dropbox.TeamLogEventTypeDashConnectorToolsCall.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashConnectorToolsCall.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashConnectorToolsCall {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashConnectorToolsCall = "dash_connector_tools_call"
    }
}
