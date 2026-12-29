import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashConnectorToolsCall: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashConnectorToolsCall.Tag

        public init() {
            self.tag = .dashConnectorToolsCall
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashConnectorToolsCall.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashConnectorToolsCall.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashConnectorToolsCall {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashConnectorToolsCall = "dash_connector_tools_call"
    }
}
