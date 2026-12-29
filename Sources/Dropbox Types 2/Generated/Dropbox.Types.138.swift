import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileRequestChange: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileRequestChange.Tag

        public init() {
            self.tag = .fileRequestChange
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileRequestChange.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileRequestChange.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileRequestChange {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestChange = "file_request_change"
    }
}
